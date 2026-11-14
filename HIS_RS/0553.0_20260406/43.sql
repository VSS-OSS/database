CREATE OR REPLACE PACKAGE BODY PKG_ALLOCATE_LOCATION AS

PROCEDURE SP_ALLOCATE_LOCATION (
    P_LOCATION_STORE_ID IN  NUMBER,
    O_NODE_ID           OUT NUMBER,
    O_FULL_PATH         OUT VARCHAR2
) IS
    PRAGMA AUTONOMOUS_TRANSACTION; 
    
    V_PARENT_NODE_ID   NUMBER;
    V_CURRENT_NODE_ID  NUMBER;
    V_LEAF_NODE_ID     NUMBER;
    V_FULL_PATH_STR    VARCHAR2(4000);
    V_CHILD_COUNT      NUMBER;
    V_PARENT_MAX       NUMBER;
    V_SAFE_MAX         NUMBER; -- Biến xử lý NULL/ZERO
    V_ALLOCATED        BOOLEAN := FALSE;
BEGIN
    FOR leaf_rec IN (
        SELECT ID FROM HIS_LOCATION_STORE
        WHERE CONNECT_BY_ISLEAF = 1 
        START WITH ID = P_LOCATION_STORE_ID
        CONNECT BY PRIOR ID = PARENT_ID 
        ORDER BY ID ASC 
    ) LOOP
        BEGIN
            SAVEPOINT TRY_BRANCH;
            V_PARENT_NODE_ID  := NULL;
            V_FULL_PATH_STR   := '';
            
            FOR rec IN (
                SELECT ID, PREFIX, MAX_CHILD, LEVEL_NUMBER, IS_LEAF, LOCATION_STORE_CODE
                FROM HIS_LOCATION_STORE
                START WITH ID = leaf_rec.ID  
                CONNECT BY PRIOR PARENT_ID = ID     
                ORDER BY LEVEL DESC 
            ) LOOP
                V_CURRENT_NODE_ID := NULL;
                
                -- XỬ LÝ NULL/ZERO TẠI ĐÂY:
                -- Nếu MAX_CHILD là NULL hoặc 0, mặc định gán là 100 để có sức chứa
                V_SAFE_MAX := NVL(rec.MAX_CHILD, 100); 
                IF V_SAFE_MAX = 0 THEN V_SAFE_MAX := 100; END IF;
                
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
                    BEGIN
                        SELECT ID, PATH INTO V_CURRENT_NODE_ID, V_FULL_PATH_STR
                        FROM HIS_LOCATION_NODE
                        WHERE LOCATION_STORE_ID = rec.ID 
                          AND (V_PARENT_NODE_ID IS NULL OR PARENT_ID = V_PARENT_NODE_ID);
                          
                        -- Nếu Node vật lý đã tồn tại nhưng kẹt IS_FULL, thử mở khóa với SAFE_MAX
                        UPDATE HIS_LOCATION_NODE 
                        SET IS_FULL = 0, MAX_CHILD = V_SAFE_MAX 
                        WHERE ID = V_CURRENT_NODE_ID AND CHILD_COUNT < V_SAFE_MAX;
                        
                        RAISE_APPLICATION_ERROR(-20009, 'STILL_FULL');
                    
                    EXCEPTION WHEN NO_DATA_FOUND THEN
                        V_CURRENT_NODE_ID := HIS_LOCATION_NODE_SEQ.NEXTVAL;
                        
                        IF V_PARENT_NODE_ID IS NULL THEN
                            V_FULL_PATH_STR := rec.PREFIX || rec.LOCATION_STORE_CODE; 
                        ELSE
                            -- Kiểm tra Cha
                            SELECT CHILD_COUNT, MAX_CHILD INTO V_CHILD_COUNT, V_PARENT_MAX 
                            FROM HIS_LOCATION_NODE WHERE ID = V_PARENT_NODE_ID FOR UPDATE;
                            
                            IF V_CHILD_COUNT >= V_PARENT_MAX THEN
                                RAISE_APPLICATION_ERROR(-20009, 'PARENT_FULL');
                            END IF;

                            UPDATE HIS_LOCATION_NODE SET CHILD_COUNT = V_CHILD_COUNT + 1 WHERE ID = V_PARENT_NODE_ID;
                            V_FULL_PATH_STR := V_FULL_PATH_STR || '_' || rec.PREFIX || LPAD(V_CHILD_COUNT + 1, 3, '0');
                        END IF;

                        INSERT INTO HIS_LOCATION_NODE (
                            ID, LOCATION_STORE_ID, PATH, PARENT_ID, LEVEL_NUMBER, 
                            CHILD_COUNT, MAX_CHILD, IS_LEAF, IS_FULL
                        ) VALUES (
                            V_CURRENT_NODE_ID, rec.ID, V_FULL_PATH_STR, V_PARENT_NODE_ID, rec.LEVEL_NUMBER, 
                            0, V_SAFE_MAX, rec.IS_LEAF, 0 
                        );
                    END;
                END;

                V_PARENT_NODE_ID := V_CURRENT_NODE_ID;
                IF rec.ID = leaf_rec.ID THEN V_LEAF_NODE_ID := V_CURRENT_NODE_ID; END IF;
            END LOOP;

            -- 4. CẤP PHÁT ITEM CHO LEAF
            IF V_LEAF_NODE_ID IS NOT NULL THEN
                SELECT CHILD_COUNT, MAX_CHILD INTO V_CHILD_COUNT, V_PARENT_MAX
                FROM HIS_LOCATION_NODE WHERE ID = V_LEAF_NODE_ID FOR UPDATE;

                IF V_CHILD_COUNT >= V_PARENT_MAX THEN
                     RAISE_APPLICATION_ERROR(-20009, 'LEAF_FULL');
                END IF;

                V_CHILD_COUNT := V_CHILD_COUNT + 1;
                O_FULL_PATH   := V_FULL_PATH_STR || '_' || LPAD(V_CHILD_COUNT, 4, '0');
                O_NODE_ID     := V_LEAF_NODE_ID;

                UPDATE HIS_LOCATION_NODE SET 
                    CHILD_COUNT = V_CHILD_COUNT,
                    FULL_PATH = O_FULL_PATH,
                    IS_FULL = CASE WHEN V_CHILD_COUNT >= MAX_CHILD THEN 1 ELSE 0 END
                WHERE ID = V_LEAF_NODE_ID;
            END IF;

            -- 5. LAN NGƯỢC FULL
            DECLARE
                V_TMP_PARENT NUMBER;
                V_UNFILLED_CHILDREN NUMBER;
            BEGIN
                SELECT PARENT_ID INTO V_TMP_PARENT FROM HIS_LOCATION_NODE WHERE ID = V_LEAF_NODE_ID;
                WHILE V_TMP_PARENT IS NOT NULL LOOP
                    SELECT COUNT(*) INTO V_UNFILLED_CHILDREN 
                    FROM HIS_LOCATION_NODE 
                    WHERE PARENT_ID = V_TMP_PARENT AND NVL(IS_FULL, 0) = 0;

                    UPDATE HIS_LOCATION_NODE P SET 
                        IS_FULL = CASE WHEN P.CHILD_COUNT >= P.MAX_CHILD AND V_UNFILLED_CHILDREN = 0 THEN 1 ELSE 0 END
                    WHERE ID = V_TMP_PARENT;
                    
                    SELECT PARENT_ID INTO V_TMP_PARENT FROM HIS_LOCATION_NODE WHERE ID = V_TMP_PARENT;
                END LOOP;
            END;

            V_ALLOCATED := TRUE;
            EXIT; 

        EXCEPTION WHEN OTHERS THEN
            IF SQLCODE IN (-20008, -20009) THEN
                ROLLBACK TO TRY_BRANCH;
            ELSE
                ROLLBACK; RAISE;
            END IF;
        END;
    END LOOP;

    IF NOT V_ALLOCATED THEN
        ROLLBACK;
        RAISE_APPLICATION_ERROR(-20008, 'Hết sức chứa tại khu vực: ' || P_LOCATION_STORE_ID);
    END IF;

    COMMIT;
END SP_ALLOCATE_LOCATION;
END PKG_ALLOCATE_LOCATION;