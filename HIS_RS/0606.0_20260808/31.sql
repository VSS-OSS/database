create or replace PROCEDURE PRO_GET_SERVICE_REQ_CLS
(
    P_INTRUCTION_DATE_FROM  IN  NUMBER,
    P_INTRUCTION_DATE_TO    IN  NUMBER,
    P_TREATMENT_CODE        IN  NVARCHAR2,
    P_PATIENT_CODE          IN  NVARCHAR2,
    P_PATIENT_NAME          IN  NVARCHAR2,
    P_REQUEST_ROOM_ID       IN  NUMBER,
    P_CURSOR                OUT SYS_REFCURSOR
)
AS
    -- Khac NULL => phong yeu cau la phong Giuong (ROOM_TYPE_CODE = 'GI') => lay du lieu theo KHOA
    -- NULL      => xu ly nhu cu, lay du lieu theo dung PHONG yeu cau
    V_DEPARTMENT_ID  HIS_ROOM.DEPARTMENT_ID%TYPE := NULL;
BEGIN
    BEGIN
        SELECT R.DEPARTMENT_ID
          INTO V_DEPARTMENT_ID
          FROM HIS_ROOM R
          JOIN HIS_ROOM_TYPE RT ON RT.ID = R.ROOM_TYPE_ID
         WHERE R.ID = P_REQUEST_ROOM_ID
           AND RT.ROOM_TYPE_CODE = 'GI';
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            V_DEPARTMENT_ID := NULL;
    END;

    OPEN P_CURSOR FOR
        SELECT
            SR.ID                                                       AS ID,
            SR.TDL_TREATMENT_CODE                                       AS TREATMENT_CODE,
            SR.SERVICE_REQ_CODE                                         AS SERVICE_REQ_CODE,
            SR.INTRUCTION_TIME                                          AS INTRUCTION_TIME,
            SR.INTRUCTION_DATE                                          AS INTRUCTION_DATE,
            (
                SELECT LISTAGG(SS3.TDL_SERVICE_NAME, ', ')
                            WITHIN GROUP (ORDER BY SS3.TDL_SERVICE_NAME)
                FROM HIS_SERE_SERV SS3
                WHERE SS3.SERVICE_REQ_ID = SR.ID
                  AND NVL(SS3.IS_DELETE, 0) = 0
                  AND NVL(SS3.IS_ACTIVE, 1) = 1
            )                                                           AS SERVICE_NAMES,
            -- Giuong benh nhan DANG NAM: V_HIS_BED_LOG theo TREATMENT_ID cua chinh y lenh,
            -- IS_ACTIVE=1, IS_DELETE=0, FINISH_TIME null (chua ket thuc); neu nhieu thi lay moi nhat.
            (
                SELECT BED_NAME FROM (
                    SELECT VBL.BED_NAME
                    FROM V_HIS_BED_LOG VBL
                    WHERE VBL.TREATMENT_ID    = SR.TREATMENT_ID
                      AND NVL(VBL.IS_ACTIVE, 1) = 1
                      AND NVL(VBL.IS_DELETE, 0) = 0
                      AND VBL.FINISH_TIME IS NULL
                    ORDER BY VBL.START_TIME DESC
                )
                WHERE ROWNUM = 1
            )                                                           AS BED_NAME,
            SR.TDL_PATIENT_NAME                                         AS PATIENT_NAME,
            SR.TDL_PATIENT_DOB                                          AS PATIENT_DOB,
            SR.TDL_PATIENT_ADDRESS                                      AS PATIENT_ADDRESS,
            SR.SERVICE_REQ_STT_ID                                       AS SERVICE_REQ_STT_ID,
            SR.SOLUTION_DES                                             AS SOLUTION_DES,
            SR.VIEW_LOGINNAME                                           AS VIEW_LOGINNAME,
            SR.TDL_PATIENT_GENDER_NAME                                  AS PATIENT_GENDER_NAME,
            (
                SELECT PT.PATIENT_TYPE_NAME
                FROM HIS_PATIENT_TYPE PT
                WHERE PT.ID = SR.TDL_PATIENT_TYPE_ID
            )                                                           AS PATIENT_TYPE_NAME,
            CASE
                WHEN SR.SERVICE_REQ_STT_ID = 3
                 AND SR.SERVICE_REQ_TYPE_ID IN (2, 13) THEN
                (
                    SELECT MAX(
                        CASE
                            WHEN (T.NUM_VAL IS NOT NULL AND T.WMIN IS NOT NULL AND T.NUM_VAL <= T.WMIN)
                              OR (T.NUM_VAL IS NOT NULL AND T.WMAX IS NOT NULL AND T.NUM_VAL >= T.WMAX)
                                THEN 3
                            WHEN (T.NUM_VAL IS NOT NULL AND T.VMIN IS NOT NULL AND T.NUM_VAL < T.VMIN)
                              OR (T.NUM_VAL IS NOT NULL AND T.VMAX IS NOT NULL AND T.NUM_VAL > T.VMAX)
                                THEN 2
                            ELSE 1
                        END
                    )
                    FROM (
                        SELECT
                            CASE WHEN REGEXP_LIKE(TRIM(TEIN.VALUE),            '^-?[0-9]+(\.[0-9]+)?$') THEN TO_NUMBER(TRIM(TEIN.VALUE))            END AS NUM_VAL,
                            CASE WHEN REGEXP_LIKE(TRIM(RG.MIN_VALUE),          '^-?[0-9]+(\.[0-9]+)?$') THEN TO_NUMBER(TRIM(RG.MIN_VALUE))          END AS VMIN,
                            CASE WHEN REGEXP_LIKE(TRIM(RG.MAX_VALUE),          '^-?[0-9]+(\.[0-9]+)?$') THEN TO_NUMBER(TRIM(RG.MAX_VALUE))          END AS VMAX,
                            CASE WHEN REGEXP_LIKE(TRIM(RG.WARNING_MIN_VALUE),  '^-?[0-9]+(\.[0-9]+)?$') THEN TO_NUMBER(TRIM(RG.WARNING_MIN_VALUE))  END AS WMIN,
                            CASE WHEN REGEXP_LIKE(TRIM(RG.WARNING_MAX_VALUE),  '^-?[0-9]+(\.[0-9]+)?$') THEN TO_NUMBER(TRIM(RG.WARNING_MAX_VALUE))  END AS WMAX
                        FROM HIS_SERE_SERV SS2
                        JOIN HIS_SERE_SERV_TEIN TEIN
                              ON TEIN.SERE_SERV_ID = SS2.ID
                             AND NVL(TEIN.IS_DELETE, 0) = 0
                        JOIN HIS_TEST_INDEX_RANGE RG
                              ON RG.TEST_INDEX_ID = TEIN.TEST_INDEX_ID
                        WHERE SS2.SERVICE_REQ_ID = SR.ID
                          AND NVL(SS2.IS_DELETE, 0) = 0
                          AND NVL(SS2.IS_ACTIVE, 1) = 1
                    ) T
                )
                ELSE NULL
            END                                                         AS WARNING
        FROM HIS_SERVICE_REQ SR
        WHERE NVL(SR.IS_ACTIVE, 0) = 1
          AND NVL(SR.IS_DELETE, 0) = 0
          AND SR.INTRUCTION_DATE BETWEEN P_INTRUCTION_DATE_FROM AND P_INTRUCTION_DATE_TO
          -- Phong Giuong (GI): lay theo KHOA cua phong. Con lai: lay dung theo PHONG yeu cau
          AND (
                (V_DEPARTMENT_ID IS NULL     AND SR.REQUEST_ROOM_ID       = P_REQUEST_ROOM_ID)
             OR (V_DEPARTMENT_ID IS NOT NULL AND SR.REQUEST_DEPARTMENT_ID = V_DEPARTMENT_ID)
              )
          AND SR.SERVICE_REQ_TYPE_ID IN (2, 13, 3, 9, 8, 5)
          AND (P_TREATMENT_CODE IS NULL OR SR.TDL_TREATMENT_CODE = P_TREATMENT_CODE)
          AND (P_PATIENT_CODE   IS NULL OR SR.TDL_PATIENT_CODE   = P_PATIENT_CODE)
          AND (P_PATIENT_NAME   IS NULL OR LOWER(SR.TDL_PATIENT_NAME) LIKE '%' || LOWER(P_PATIENT_NAME) || '%')
          -- Benh nhan CHUA ket thuc dieu tri
          AND EXISTS (
                SELECT 1
                FROM HIS_TREATMENT TR
                WHERE TR.ID = SR.TREATMENT_ID
                  AND (TR.IS_PAUSE IS NULL OR TR.IS_PAUSE <> 1)        -- 1 = dang dieu tri (chua ket thuc)
                  AND NVL(TR.IS_DELETE, 0) = 0
          )
          -- Y lenh phai co it nhat 1 dich vu (Danh sach B)
          AND EXISTS (
                SELECT 1
                FROM HIS_SERE_SERV SS
                WHERE SS.SERVICE_REQ_ID = SR.ID
                  AND NVL(SS.IS_DELETE, 0) = 0
                  AND NVL(SS.IS_ACTIVE, 1) = 1
          )
        ORDER BY SR.TDL_TREATMENT_CODE, SR.SERVICE_REQ_CODE;
END PRO_GET_SERVICE_REQ_CLS;