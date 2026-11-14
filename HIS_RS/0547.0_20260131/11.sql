CREATE OR REPLACE PACKAGE PKG_ALLOCATE_LOCATION AS

  PROCEDURE SP_ALLOCATE_LOCATION (
      P_LOCATION_STORE_ID IN  NUMBER,
      O_NODE_ID            OUT NUMBER,
      O_FULL_PATH          OUT VARCHAR2
  );

END PKG_ALLOCATE_LOCATION;
/
CREATE OR REPLACE PACKAGE BODY PKG_ALLOCATE_LOCATION AS

PROCEDURE SP_ALLOCATE_LOCATION (
    P_LOCATION_STORE_ID IN  NUMBER,
    O_NODE_ID            OUT NUMBER,
    O_FULL_PATH          OUT VARCHAR2
) IS
    V_NODE_ID        NUMBER;
    V_PARENT_ID      NUMBER;
    V_IS_LEAF        NUMBER;
    V_MAX_CHILD      NUMBER;
    V_CHILD_COUNT    NUMBER;
    V_LEVEL_NUMBER   NUMBER;
    V_FULL_PATH      VARCHAR2(4000);
    V_STORE_ID       NUMBER;

    ----------------------------------------------------------------
    -- Kiểm tra parent đã FULL chưa
    ----------------------------------------------------------------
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
    -- 1. TÌM NODE CHƯA FULL (DFS)
    ----------------------------------------------------------------
    V_PARENT_ID := NULL;

    BEGIN
        LOOP
            SELECT ID,
                   LOCATION_STORE_ID,
                   IS_LEAF,
                   MAX_CHILD,
                   CHILD_COUNT,
                   LEVEL_NUMBER,
                   FULL_PATH
            INTO   V_NODE_ID,
                   V_STORE_ID,
                   V_IS_LEAF,
                   V_MAX_CHILD,
                   V_CHILD_COUNT,
                   V_LEVEL_NUMBER,
                   V_FULL_PATH
            FROM (
                SELECT N.*
                FROM HIS_LOCATION_NODE N
                WHERE N.LOCATION_STORE_ID = P_LOCATION_STORE_ID
                  AND NVL(N.IS_FULL,0) = 0
                  AND (V_PARENT_ID IS NULL OR N.PARENT_ID = V_PARENT_ID)
                ORDER BY NVL(N.NUM_ORDER, 9999) DESC, N.ID
            )
            WHERE ROWNUM = 1;

            EXIT WHEN V_IS_LEAF = 1;
            V_PARENT_ID := V_NODE_ID;
        END LOOP;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            ----------------------------------------------------------------
            -- KHÔNG CÓ NODE → TẠO NODE GỐC
            ----------------------------------------------------------------
            SELECT MAX_CHILD, IS_LEAF
            INTO   V_MAX_CHILD, V_IS_LEAF
            FROM HIS_LOCATION_STORE
            WHERE ID = P_LOCATION_STORE_ID;

            INSERT INTO HIS_LOCATION_NODE (
                ID, LOCATION_STORE_ID, PARENT_ID,
                LEVEL_NUMBER, FULL_PATH,
                CHILD_COUNT, MAX_CHILD,
                IS_LEAF, IS_FULL
            ) VALUES (
                HIS_LOCATION_NODE_SEQ.NEXTVAL,
                P_LOCATION_STORE_ID,
                NULL,
                1,
                TO_CHAR(P_LOCATION_STORE_ID),
                0,
                V_MAX_CHILD,
                V_IS_LEAF,
                0
            )
            RETURNING ID, FULL_PATH
            INTO V_NODE_ID, V_FULL_PATH;
    END;

    ----------------------------------------------------------------
    -- 2. TĂNG CHILD_COUNT
    ----------------------------------------------------------------
    UPDATE HIS_LOCATION_NODE
    SET CHILD_COUNT = NVL(CHILD_COUNT,0) + 1
    WHERE ID = V_NODE_ID;

    ----------------------------------------------------------------
    -- 3. ĐÁNH DẤU FULL
    ----------------------------------------------------------------
    UPDATE HIS_LOCATION_NODE
    SET IS_FULL = 1
    WHERE ID = V_NODE_ID
      AND CHILD_COUNT >= MAX_CHILD;

    ----------------------------------------------------------------
    -- 4. LAN NGƯỢC FULL LÊN CHA
    ----------------------------------------------------------------
    SELECT PARENT_ID
    INTO V_PARENT_ID
    FROM HIS_LOCATION_NODE
    WHERE ID = V_NODE_ID;

    WHILE V_PARENT_ID IS NOT NULL LOOP
        IF FN_IS_PARENT_FULL(V_PARENT_ID) = 1 THEN
            UPDATE HIS_LOCATION_NODE
            SET IS_FULL = 1
            WHERE ID = V_PARENT_ID;

            SELECT PARENT_ID
            INTO V_PARENT_ID
            FROM HIS_LOCATION_NODE
            WHERE ID = V_PARENT_ID;
        ELSE
            EXIT;
        END IF;
    END LOOP;

    ----------------------------------------------------------------
    -- 5. OUTPUT
    ----------------------------------------------------------------
    O_NODE_ID   := V_NODE_ID;
    O_FULL_PATH := V_FULL_PATH;

END SP_ALLOCATE_LOCATION;

END PKG_ALLOCATE_LOCATION;
/