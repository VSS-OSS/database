create or replace PROCEDURE PRO_AGGR_EXAM_EXPORT (
    P_AGGR_EXP_MEST_IDS  IN T_NUMBER,
    P_CHILD_EXP_MEST_IDS IN T_NUMBER,
    P_SERVICE_REQ_IDS    IN T_NUMBER,
    P_MEDICINE_IDS       IN T_NUMBER,
    P_MATERIAL_IDS       IN T_NUMBER,
    P_FINISH_TIME        IN NUMBER,
    P_LOGIN_NAME         IN VARCHAR2,
    P_USER_NAME          IN VARCHAR2,
    O_RESULT             OUT NUMBER
)
AS
    V_IDS_STR VARCHAR2(4000) := '';
    V_IDX      NUMBER;
BEGIN
    O_RESULT := 0;

    -- CONVERT IDS SANG STRING DE LOG
    IF P_AGGR_EXP_MEST_IDS IS NOT NULL
       AND P_AGGR_EXP_MEST_IDS.COUNT > 0 THEN
        FOR V_IDX IN 1 .. P_AGGR_EXP_MEST_IDS.COUNT LOOP
            IF V_IDX > 1 THEN
                V_IDS_STR := V_IDS_STR || ',';
            END IF;
            V_IDS_STR := V_IDS_STR || P_AGGR_EXP_MEST_IDS(V_IDX);
            -- Tranh loi vuot qua 4000 ky tu cho V_IDS_STR
            EXIT WHEN LENGTH(V_IDS_STR) > 3900;
        END LOOP;
    END IF;

    PRO_INSERT_DB_LOG(
        'PRC_AGGR_EXAM_EXPORT',
        'BEGIN. P_LOGIN_NAME: ' || P_LOGIN_NAME
            || ' P_FINISH_TIME: ' || P_FINISH_TIME
            || ' P_AGGR_EXP_MEST_IDS: [' || V_IDS_STR || ']',
        'BEGIN'
    );

    -- 1. UPDATE PHIEU CON
    IF P_CHILD_EXP_MEST_IDS IS NOT NULL
       AND P_CHILD_EXP_MEST_IDS.COUNT > 0 THEN
        UPDATE HIS_EXP_MEST
        SET    EXP_MEST_STT_ID    = 5,
               FINISH_TIME        = P_FINISH_TIME,
               LAST_EXP_LOGINNAME = P_LOGIN_NAME,
               LAST_EXP_USERNAME  = P_USER_NAME,
               LAST_EXP_TIME      = P_FINISH_TIME
        WHERE  ID IN (
                   SELECT COLUMN_VALUE
                   FROM   TABLE(P_CHILD_EXP_MEST_IDS)
               );
    END IF;

    -- 2. UPDATE HIS_SERVICE_REQ
    IF P_SERVICE_REQ_IDS IS NOT NULL
       AND P_SERVICE_REQ_IDS.COUNT > 0 THEN
        UPDATE HIS_SERVICE_REQ
        SET    SERVICE_REQ_STT_ID = 3,
               FINISH_TIME        = P_FINISH_TIME,
               EXECUTE_LOGINNAME  = P_LOGIN_NAME,
               EXECUTE_USERNAME   = P_USER_NAME
        WHERE  ID IN (
                   SELECT COLUMN_VALUE
                   FROM   TABLE(P_SERVICE_REQ_IDS)
               );
    END IF;

    -- 3. UPDATE PHIEU CHA
    IF P_AGGR_EXP_MEST_IDS IS NOT NULL
       AND P_AGGR_EXP_MEST_IDS.COUNT > 0 THEN
        UPDATE HIS_EXP_MEST
        SET    IS_EXPORT_EQUAL_APPROVE = 1,
               EXP_MEST_STT_ID         = 5,
               FINISH_TIME             = P_FINISH_TIME,
               LAST_EXP_LOGINNAME      = P_LOGIN_NAME,
               LAST_EXP_USERNAME       = P_USER_NAME,
               LAST_EXP_TIME           = P_FINISH_TIME
        WHERE  ID IN (
                   SELECT COLUMN_VALUE
                   FROM   TABLE(P_AGGR_EXP_MEST_IDS)
               );
    END IF;

    -- 4. UPDATE HIS_EXP_MEST_MEDICINE
    IF P_MEDICINE_IDS IS NOT NULL
       AND P_MEDICINE_IDS.COUNT > 0 THEN
        UPDATE HIS_EXP_MEST_MEDICINE
        SET    IS_EXPORT     = 1,
               EXP_LOGINNAME = P_LOGIN_NAME,
               EXP_USERNAME  = P_USER_NAME,
               EXP_TIME      = P_FINISH_TIME
        WHERE  ID IN (
                   SELECT COLUMN_VALUE
                   FROM   TABLE(P_MEDICINE_IDS)
               );
    END IF;

    -- 5. UPDATE HIS_MEDICINE_BEAN
    IF P_MEDICINE_IDS IS NOT NULL
       AND P_MEDICINE_IDS.COUNT > 0 THEN
        UPDATE HIS_MEDICINE_BEAN
        SET    IS_ACTIVE            = 1,
               MEDI_STOCK_ID        = NULL,
               EXP_MEST_MEDICINE_ID = NULL
        WHERE  EXP_MEST_MEDICINE_ID IN (
                   SELECT COLUMN_VALUE
                   FROM   TABLE(P_MEDICINE_IDS)
               );
    END IF;

    -- 6. UPDATE HIS_EXP_MEST_MATERIAL
    IF P_MATERIAL_IDS IS NOT NULL
       AND P_MATERIAL_IDS.COUNT > 0 THEN
        UPDATE HIS_EXP_MEST_MATERIAL
        SET    IS_EXPORT     = 1,
               EXP_LOGINNAME = P_LOGIN_NAME,
               EXP_USERNAME  = P_USER_NAME,
               EXP_TIME      = P_FINISH_TIME
        WHERE  ID IN (
                   SELECT COLUMN_VALUE
                   FROM   TABLE(P_MATERIAL_IDS)
               );
    END IF;

    -- 7. UPDATE HIS_MATERIAL_BEAN
    IF P_MATERIAL_IDS IS NOT NULL
       AND P_MATERIAL_IDS.COUNT > 0 THEN
        UPDATE HIS_MATERIAL_BEAN
        SET    IS_ACTIVE             = 1,
               MEDI_STOCK_ID         = NULL,
               EXP_MEST_MATERIAL_ID  = NULL
        WHERE  EXP_MEST_MATERIAL_ID IN (
                   SELECT COLUMN_VALUE
                   FROM   TABLE(P_MATERIAL_IDS)
               );
    END IF;

    COMMIT;

    PRO_INSERT_DB_LOG(
        'PRC_AGGR_EXAM_EXPORT',
        'END. P_AGGR_EXP_MEST_IDS: [' || V_IDS_STR || ']',
        'END'
    );

    O_RESULT  := 1;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        PRO_INSERT_DB_LOG(
            'PRC_AGGR_EXAM_EXPORT',
            'ERROR. P_AGGR_EXP_MEST_IDS: [' || V_IDS_STR || ']'
                || ' MESSAGE: ' || SQLERRM,
            'ERROR'
        );
        O_RESULT  := 0;
END PRO_AGGR_EXAM_EXPORT;