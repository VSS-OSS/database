create or replace PACKAGE BODY PKG_ALLOCATE_LOCATION AS

PROCEDURE SP_ALLOCATE_LOCATION (
    P_LOCATION_STORE_ID IN  NUMBER,
    O_NODE_ID           OUT NUMBER,
    O_FULL_PATH         OUT VARCHAR2
) IS
    V_NODE_ID        NUMBER;
    
    -- [SỬA 1] Khai báo thêm biến V_PARENT_NODE_ID dùng cho vòng lặp tìm kiếm
    V_PARENT_NODE_ID NUMBER; 
    
    -- [SỬA 2] Khai báo thêm biến V_PARENT_ID dùng cho vòng lặp update ngược lên cha ở cuối
    V_PARENT_ID      NUMBER;
    
    V_IS_LEAF        NUMBER;
    V_MAX_CHILD      NUMBER;
    V_CHILD_COUNT    NUMBER;
    V_LEVEL_NUMBER   NUMBER;
    V_FULL_PATH      VARCHAR2(4000);
    V_STORE_ID       NUMBER;
    V_FOUND          BOOLEAN := FALSE;
    
    -- [SỬA 3] Khai báo biến V_NEW_STORE_ID
    V_NEW_STORE_ID   NUMBER; 

    FUNCTION FN_IS_PARENT_FULL (P_PARENT_ID NUMBER) RETURN NUMBER IS
        V_CNT NUMBER;
    BEGIN
        SELECT COUNT(*)
        INTO V_CNT
        FROM HIS_LOCATION_NODE
        WHERE PARENT_ID = P_PARENT_ID
          AND NVL(IS_FULL,0) = 0;

        RETURN CASE WHEN V_CNT = 0 THEN 1 ELSE 0 END;
    END FN_IS_PARENT_FULL;

BEGIN
    ----------------------------------------------------------------
    -- 1. TÌM NODE CHƯA FULL (DFS) HOẶC TẠO MỚI
    ----------------------------------------------------------------
    V_PARENT_NODE_ID := NULL;
    V_STORE_ID       := P_LOCATION_STORE_ID;

    LOOP
        BEGIN
            ------------------------------------------------------------
            -- A. TÌM NODE CÓ SẴN
            ------------------------------------------------------------
            SELECT ID, LOCATION_STORE_ID, IS_LEAF, MAX_CHILD, LEVEL_NUMBER, FULL_PATH
            INTO   V_NODE_ID, V_STORE_ID, V_IS_LEAF, V_MAX_CHILD, V_LEVEL_NUMBER, V_FULL_PATH
            FROM (
                SELECT N.*
                FROM HIS_LOCATION_NODE N
                WHERE N.LOCATION_STORE_ID = V_STORE_ID
                  AND NVL(N.IS_FULL,0) = 0
                  AND (V_PARENT_NODE_ID IS NULL OR N.PARENT_ID = V_PARENT_NODE_ID)
                ORDER BY NVL(N.NUM_ORDER, 9999) DESC, N.ID
            )
            WHERE ROWNUM = 1;

            EXIT WHEN V_IS_LEAF = 1;
            V_PARENT_NODE_ID := V_NODE_ID;

        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                ------------------------------------------------------------
                -- B. NẾU KHÔNG CÓ NODE -> KIỂM TRA CẤU HÌNH STORE CON
                ------------------------------------------------------------
                BEGIN
                    -- Tìm xem Store hiện tại đã có cấu hình con (Leaf) chưa
                    SELECT ID, MAX_CHILD, IS_LEAF 
                    INTO   V_STORE_ID, V_MAX_CHILD, V_IS_LEAF
                    FROM HIS_LOCATION_STORE 
                    WHERE PARENT_ID = V_STORE_ID AND IS_ACTIVE = 1 AND IS_DELETE = 0 AND ROWNUM = 1;
                    
                EXCEPTION WHEN NO_DATA_FOUND THEN
                    -- NẾU CHƯA CÓ STORE CON -> TẠO MỚI STORE LÁ (Inhert từ cha)
                    V_NEW_STORE_ID := HIS_LOCATION_STORE_SEQ.NEXTVAL;
                    
                    -- [SỬA 4] Chỉnh lại câu INSERT cho khớp số lượng cột
                    INSERT INTO HIS_LOCATION_STORE (
                        ID, LOCATION_STORE_NAME, PARENT_ID,
                        MAX_CHILD, LEVEL_NUMBER, IS_LEAF, DATA_STORE_ID, PREFIX, LOCATION_STORE_CODE
                    )
                    SELECT 
                        V_NEW_STORE_ID, 
                        LOCATION_STORE_NAME || ' - Sub', 
                        ID, -- ID cha (V_STORE_ID hiện tại)
                        MAX_CHILD, 
                        NVL(LEVEL_NUMBER, 0) + 1, -- Tăng Level Store lên 1
                        1, -- IS_LEAF = 1 (Mặc định tạo Store mới là LÁ)
                        DATA_STORE_ID, PREFIX,
                        LOCATION_STORE_CODE || '_' || V_NEW_STORE_ID
                    FROM HIS_LOCATION_STORE WHERE ID = V_STORE_ID;
                    
                    V_STORE_ID := V_NEW_STORE_ID;
                    
                    -- Lấy lại thông tin Store vừa tạo
                    SELECT MAX_CHILD, IS_LEAF INTO V_MAX_CHILD, V_IS_LEAF
                    FROM HIS_LOCATION_STORE WHERE ID = V_STORE_ID;
                END;

                ------------------------------------------------------------
                -- C. TẠO NODE MỚI DỰA TRÊN STORE VỪA TÌM/TẠO
                ------------------------------------------------------------
                IF V_PARENT_NODE_ID IS NULL THEN
                    V_LEVEL_NUMBER := 0;
                    V_FULL_PATH := NULL;
                ELSE
                    SELECT LEVEL_NUMBER, FULL_PATH INTO V_LEVEL_NUMBER, V_FULL_PATH
                    FROM HIS_LOCATION_NODE WHERE ID = V_PARENT_NODE_ID;
                END IF;

                INSERT INTO HIS_LOCATION_NODE (
                    ID, LOCATION_STORE_ID, PARENT_ID, LEVEL_NUMBER, FULL_PATH,
                    CHILD_COUNT, MAX_CHILD, IS_LEAF, IS_FULL
                ) VALUES (
                    HIS_LOCATION_NODE_SEQ.NEXTVAL,
                    V_STORE_ID,
                    V_PARENT_NODE_ID,
                    V_LEVEL_NUMBER + 1,
                    CASE WHEN V_FULL_PATH IS NULL THEN TO_CHAR(V_STORE_ID) 
                         ELSE V_FULL_PATH || '/' || HIS_LOCATION_NODE_SEQ.CURRVAL END,
                    0, V_MAX_CHILD, V_IS_LEAF, 0
                )
                RETURNING ID, FULL_PATH, IS_LEAF INTO V_NODE_ID, V_FULL_PATH, V_IS_LEAF;

                EXIT WHEN V_IS_LEAF = 1;
                V_PARENT_NODE_ID := V_NODE_ID;
        END;
    END LOOP;

    ----------------------------------------------------------------
    -- 2. TĂNG CHILD_COUNT CHO NODE VỪA TÌM/TẠO ĐƯỢC
    ----------------------------------------------------------------
    UPDATE HIS_LOCATION_NODE
    SET CHILD_COUNT = NVL(CHILD_COUNT,0) + 1
    WHERE ID = V_NODE_ID;

    ----------------------------------------------------------------
    -- 3. ĐÁNH DẤU FULL CHO NODE HIỆN TẠI
    ----------------------------------------------------------------
    UPDATE HIS_LOCATION_NODE
    SET IS_FULL = 1
    WHERE ID = V_NODE_ID
      AND CHILD_COUNT >= MAX_CHILD;

    ----------------------------------------------------------------
    -- 4. LAN NGƯỢC FULL LÊN CHA
    ----------------------------------------------------------------
    SELECT PARENT_ID INTO V_PARENT_ID FROM HIS_LOCATION_NODE WHERE ID = V_NODE_ID;

    WHILE V_PARENT_ID IS NOT NULL LOOP
        IF FN_IS_PARENT_FULL(V_PARENT_ID) = 1 THEN
            UPDATE HIS_LOCATION_NODE SET IS_FULL = 1 WHERE ID = V_PARENT_ID;
            SELECT PARENT_ID INTO V_PARENT_ID FROM HIS_LOCATION_NODE WHERE ID = V_PARENT_ID;
        ELSE
            EXIT;
        END IF;
    END LOOP;

    O_NODE_ID   := V_NODE_ID;
    O_FULL_PATH := V_FULL_PATH;

END SP_ALLOCATE_LOCATION;
END PKG_ALLOCATE_LOCATION;