create or replace PACKAGE BODY PKG_ALLOCATE_LOCATION AS

PROCEDURE SP_ALLOCATE_LOCATION (
    P_LOCATION_STORE_ID IN  NUMBER,
    O_NODE_ID           OUT NUMBER,
    O_FULL_PATH         OUT VARCHAR2
) IS
    -- THÊM DÒNG NÀY ĐỂ TẠO GIAO DỊCH ĐỘC LẬP (Tránh lỗi ORA-04092 khi gọi từ Trigger)
    PRAGMA AUTONOMOUS_TRANSACTION; 
    
    V_PARENT_NODE_ID   NUMBER;
    V_CURRENT_NODE_ID  NUMBER;
    V_LEAF_NODE_ID     NUMBER;
    V_FULL_PATH_STR    VARCHAR2(4000);
    V_CHILD_COUNT      NUMBER;
    V_ROOT_EXISTS      NUMBER;
    V_ALLOCATED        BOOLEAN := FALSE;
BEGIN

    -- 0. LẶP QUA TẤT CẢ CÁC NHÁNH LÁ (DFS)
    -- Thay vì ROWNUM = 1 cứng nhắc, ta duyệt lần lượt TAGZ1 rồi đến TAGZ2
    FOR leaf_rec IN (
        SELECT ID 
        FROM HIS_LOCATION_STORE
        WHERE CONNECT_BY_ISLEAF = 1 
        START WITH ID = P_LOCATION_STORE_ID
        CONNECT BY PRIOR ID = PARENT_ID 
        ORDER BY ID ASC 
    ) LOOP
        BEGIN
            -- Đặt điểm khôi phục, nếu nhánh TAGZ1 đầy, hệ thống lùi lại và thử TAGZ2
            SAVEPOINT TRY_BRANCH;
            
            V_PARENT_NODE_ID  := NULL;
            V_CURRENT_NODE_ID := NULL;
            V_LEAF_NODE_ID    := NULL;
            V_FULL_PATH_STR   := '';
            
            -- 1. DUYỆT TỪ CHA XUỐNG CON TRONG NHÁNH NÀY
            FOR rec IN (
                SELECT ID, PREFIX, MAX_CHILD, LEVEL_NUMBER, IS_LEAF, LOCATION_STORE_CODE
                FROM HIS_LOCATION_STORE
                START WITH ID = leaf_rec.ID  
                CONNECT BY PRIOR PARENT_ID = ID     
                ORDER BY LEVEL DESC 
            ) LOOP
                V_CURRENT_NODE_ID := NULL;
                
                -- 2. TÌM NODE CŨ CÒN TRỐNG
                BEGIN
                    SELECT ID, PATH INTO V_CURRENT_NODE_ID, V_FULL_PATH_STR
                    FROM (
                        SELECT ID, PATH FROM HIS_LOCATION_NODE 
                        WHERE LOCATION_STORE_ID = rec.ID
                          AND (V_PARENT_NODE_ID IS NULL OR PARENT_ID = V_PARENT_NODE_ID)
                          AND NVL(IS_FULL, 0) = 0
                        ORDER BY ID ASC 
                    ) WHERE ROWNUM = 1;
                    
                EXCEPTION WHEN NO_DATA_FOUND THEN
                    -- 3. TẠO MỚI NODE NẾU HỢP LỆ
                    V_CURRENT_NODE_ID := HIS_LOCATION_NODE_SEQ.NEXTVAL;
                    
                    IF V_PARENT_NODE_ID IS NULL THEN
                        -- XỬ LÝ TỦ GỐC
                        SELECT COUNT(*) INTO V_ROOT_EXISTS FROM HIS_LOCATION_NODE 
                        WHERE LOCATION_STORE_ID = rec.ID AND PARENT_ID IS NULL;

                        IF V_ROOT_EXISTS > 0 THEN
                            RAISE_APPLICATION_ERROR(-20008, 'FULL_ROOT');
                        END IF;

                        V_FULL_PATH_STR := rec.PREFIX || rec.LOCATION_STORE_CODE; 
                    ELSE
                        -- XỬ LÝ TẦNG/GIÁ CON
                        DECLARE 
                            V_PARENT_MAX NUMBER;
                            V_SIBLING_BLUEPRINTS NUMBER;
                            V_MY_INSTANCES NUMBER;
                            V_ALLOWED_INSTANCES NUMBER;
                        BEGIN
                            -- Kiểm tra Tủ/Tầng Cha có cho phép nhét thêm con không
                            SELECT CHILD_COUNT, MAX_CHILD INTO V_CHILD_COUNT, V_PARENT_MAX 
                            FROM HIS_LOCATION_NODE WHERE ID = V_PARENT_NODE_ID;
                            
                            IF V_CHILD_COUNT >= V_PARENT_MAX THEN
                                RAISE_APPLICATION_ERROR(-20009, 'FULL_PARENT');
                            END IF;

                            -- LUẬT CHIA SẺ SỨC CHỨA: 
                            -- Đếm xem cấu trúc Cha có bao nhiêu Tầng khai báo sẵn (VD: TAGZ1, TAGZ2 => 2)
                            SELECT COUNT(*) INTO V_SIBLING_BLUEPRINTS 
                            FROM HIS_LOCATION_STORE 
                            WHERE NVL(PARENT_ID, 0) = NVL((SELECT PARENT_ID FROM HIS_LOCATION_STORE WHERE ID = rec.ID), 0);
                            
                            -- Node vật lý thực tế của Tầng này đang có trong Cha
                            SELECT COUNT(*) INTO V_MY_INSTANCES 
                            FROM HIS_LOCATION_NODE 
                            WHERE LOCATION_STORE_ID = rec.ID AND PARENT_ID = V_PARENT_NODE_ID;

                            -- Chia giới hạn: Nếu khai báo 2 Tầng (Z1, Z2), MAX_CHILD tủ là 2 -> Mỗi tầng chỉ sinh tối đa 1 node.
                            V_ALLOWED_INSTANCES := FLOOR(V_PARENT_MAX / V_SIBLING_BLUEPRINTS);
                            IF V_ALLOWED_INSTANCES < 1 THEN V_ALLOWED_INSTANCES := 1; END IF;

                            IF V_MY_INSTANCES >= V_ALLOWED_INSTANCES THEN
                                RAISE_APPLICATION_ERROR(-20009, 'FULL_BLUEPRINT_LIMIT');
                            END IF;

                            -- Nếu qua được hết bài test, tăng đếm con của Cha và tạo mới
                            UPDATE HIS_LOCATION_NODE SET CHILD_COUNT = V_CHILD_COUNT + 1 WHERE ID = V_PARENT_NODE_ID;
                            V_FULL_PATH_STR := V_FULL_PATH_STR || '_' || rec.PREFIX || LPAD(V_CHILD_COUNT + 1, 3, '0');
                        END;
                    END IF;

                    INSERT INTO HIS_LOCATION_NODE (
                        ID, LOCATION_STORE_ID, PATH, PARENT_ID, LEVEL_NUMBER, 
                        CHILD_COUNT, MAX_CHILD, IS_LEAF, IS_FULL
                    ) VALUES (
                        V_CURRENT_NODE_ID, rec.ID, V_FULL_PATH_STR, V_PARENT_NODE_ID, rec.LEVEL_NUMBER, 
                        0, rec.MAX_CHILD, rec.IS_LEAF, 0 
                    );
                END;

                V_PARENT_NODE_ID := V_CURRENT_NODE_ID;
                IF rec.ID = leaf_rec.ID THEN 
                    V_LEAF_NODE_ID := V_CURRENT_NODE_ID; 
                END IF;
            END LOOP;

            -- 4. CẤP PHÁT SỐ ITEM CHO GIÁ CUỐI
            IF V_LEAF_NODE_ID IS NOT NULL THEN
                SELECT CHILD_COUNT INTO V_CHILD_COUNT
                FROM HIS_LOCATION_NODE WHERE ID = V_LEAF_NODE_ID FOR UPDATE;

                V_CHILD_COUNT := V_CHILD_COUNT + 1;
                O_FULL_PATH   := V_FULL_PATH_STR || '_' || LPAD(V_CHILD_COUNT, 4, '0');
                O_NODE_ID     := V_LEAF_NODE_ID;

                UPDATE HIS_LOCATION_NODE SET 
                    CHILD_COUNT = V_CHILD_COUNT,
                    FULL_PATH = O_FULL_PATH,
                    IS_FULL = CASE WHEN V_CHILD_COUNT >= MAX_CHILD THEN 1 ELSE 0 END
                WHERE ID = V_LEAF_NODE_ID;
            END IF;

            -- 5. LAN NGƯỢC TÌNH TRẠNG FULL LÊN TRÊN
            DECLARE
                V_TMP_PARENT NUMBER;
                V_CHECK_FULL NUMBER;
            BEGIN
                SELECT PARENT_ID INTO V_TMP_PARENT FROM HIS_LOCATION_NODE WHERE ID = V_LEAF_NODE_ID;
                WHILE V_TMP_PARENT IS NOT NULL LOOP
                    SELECT COUNT(*) INTO V_CHECK_FULL FROM HIS_LOCATION_NODE 
                    WHERE PARENT_ID = V_TMP_PARENT AND NVL(IS_FULL, 0) = 0;

                    UPDATE HIS_LOCATION_NODE P SET 
                        IS_FULL = CASE WHEN P.CHILD_COUNT >= P.MAX_CHILD AND V_CHECK_FULL = 0 THEN 1 ELSE 0 END
                    WHERE ID = V_TMP_PARENT;
                    
                    SELECT PARENT_ID INTO V_TMP_PARENT FROM HIS_LOCATION_NODE WHERE ID = V_TMP_PARENT;
                END LOOP;
            END;

            -- NẾU THÀNH CÔNG, DỪNG VÒNG LẶP (Đã tìm được chỗ trống)
            V_ALLOCATED := TRUE;
            EXIT; 

        EXCEPTION 
            WHEN OTHERS THEN
                -- Nếu nhánh này đầy (bắt các mã lỗi tuỳ chỉnh -20008, -20009), khôi phục dữ liệu để thử nhánh tiếp theo
                IF SQLCODE = -20008 OR SQLCODE = -20009 THEN
                    ROLLBACK TO TRY_BRANCH;
                ELSE
                    -- Phải ROLLBACK giao dịch độc lập trước khi đẩy lỗi ra ngoài
                    ROLLBACK; 
                    RAISE;
                END IF;
        END;
    END LOOP;

    -- 6. TỔNG KẾT: NẾU THỬ HẾT CÁC NHÁNH MÀ VẪN KHÔNG CÓ CHỖ TRỐNG
    IF NOT V_ALLOCATED THEN
        DECLARE V_ROOT_PREFIX VARCHAR2(50); V_ROOT_CODE VARCHAR2(50);
        BEGIN
            SELECT PREFIX, LOCATION_STORE_CODE INTO V_ROOT_PREFIX, V_ROOT_CODE 
            FROM HIS_LOCATION_STORE WHERE ID = P_LOCATION_STORE_ID;
            
            ROLLBACK; -- Đảm bảo Rollback trước khi ném lỗi
            RAISE_APPLICATION_ERROR(-20008, 'Lỗi: Tủ/Khu vực (' || V_ROOT_PREFIX || V_ROOT_CODE || ') đã hết sức chứa hoàn toàn.');
        EXCEPTION WHEN NO_DATA_FOUND THEN
            ROLLBACK; -- Đảm bảo Rollback trước khi ném lỗi
            RAISE_APPLICATION_ERROR(-20008, 'Lỗi: Cấu trúc kho này đã hết sức chứa hoàn toàn.');
        END;
    END IF;

    -- LƯU THAY ĐỔI XUỐNG DATABASE CHO GIAO DỊCH ĐỘC LẬP NÀY
    COMMIT;

END SP_ALLOCATE_LOCATION;
END PKG_ALLOCATE_LOCATION;