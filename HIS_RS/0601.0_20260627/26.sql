CREATE OR REPLACE VIEW V_HIS_KSK_SYNC
AS
WITH KSK_BASE AS
(
    -- 1) DOAI XE (DRIVER) ------------------------------------------------
    SELECT 1                       AS KSK_TYPE_ID,
           N'Lai xe'               AS KSK_TYPE_NAME,
           D.ID                    AS KSK_RECORD_ID,
           D.KSK_DRIVER_CODE       AS KSK_RECORD_CODE,
           D.SERVICE_REQ_ID        AS SERVICE_REQ_ID,
           D.CONCLUSION_TIME       AS CONCLUSION_TIME,
           D.CONCLUSION            AS CONCLUSION,
           D.CONCLUDER_USERNAME    AS CONCLUDER_USERNAME
    FROM HIS_KSK_DRIVER D
    WHERE D.IS_ACTIVE = 1

    UNION ALL
    -- 2) SUC KHOE CHUNG (GENERAL) ---------------------------------------
    SELECT 2, N'Suc khoe chung',
           G.ID, G.KSK_GENERAL_CODE, G.SERVICE_REQ_ID,
           G.CONCLUSION_TIME, G.CONCLUSION_ICD_NAME, G.CONCLUDER_USERNAME
    FROM HIS_KSK_GENERAL G
    WHERE G.IS_ACTIVE = 1

    UNION ALL
    -- 3) BENH NGHE NGHIEP (OCCUPATIONAL) --------------------------------
    SELECT 3, N'Benh nghe nghiep',
           O.ID, O.KSK_OCCUPATIONAL_CODE, O.SERVICE_REQ_ID,
           O.CONCLUSION_TIME, O.CONCLUSION, O.CONCLUDER_USERNAME
    FROM HIS_KSK_OCCUPATIONAL O
    WHERE O.IS_ACTIVE = 1

    UNION ALL
    -- 4) LAI XE DINH KY (PERIOD_DRIVER) ---------------------------------
    SELECT 4, N'Lai xe dinh ky',
           P.ID, P.KSK_PERIOD_DRIVER_CODE, P.SERVICE_REQ_ID,
           P.CONCLUSION_TIME, P.CONCLUDE, CAST(NULL AS VARCHAR2(200))
    FROM HIS_KSK_PERIOD_DRIVER P
    WHERE P.IS_ACTIVE = 1

    UNION ALL
    -- 5) KHAC (OTHER) ---------------------------------------------------
    SELECT 5, N'Khac',
           T.ID, CAST(NULL AS VARCHAR2(50)), T.SERVICE_REQ_ID,
           CAST(NULL AS NUMBER), T.CONCLUDE, CAST(NULL AS VARCHAR2(200))
    FROM HIS_KSK_OTHER T
    WHERE T.IS_ACTIVE = 1
)
SELECT
    -- (1) Loai KSK
    K.KSK_TYPE_ID,
    K.KSK_TYPE_NAME,
    -- (2) ID + ma ho so KSK
    K.KSK_RECORD_ID,
    K.KSK_RECORD_CODE,
    -- (4) Luot dieu tri / y lenh / phong thuc hien (lay chung tu SERVICE_REQ)
    K.SERVICE_REQ_ID,
    SERE.SERVICE_REQ_CODE,
    SERE.TREATMENT_ID           AS TDL_TREATMENT_ID,
    SERE.TDL_TREATMENT_CODE,
    SERE.EXECUTE_ROOM_ID,
    EXRO.ROOM_CODE              AS EXECUTE_ROOM_CODE,
    EXRO.ROOM_NAME              AS EXECUTE_ROOM_NAME,
    -- (3) Thong tin benh nhan
    SERE.TDL_PATIENT_CODE,
    SERE.TDL_PATIENT_NAME,
    SERE.TDL_PATIENT_DOB,
    SERE.TDL_PATIENT_GENDER_ID,
    SERE.TDL_PATIENT_GENDER_NAME,
    -- (5) Ket luan
    K.CONCLUSION_TIME,
    K.CONCLUSION,
    K.CONCLUDER_USERNAME,
    -- (6) Trang thai day (LEFT JOIN HIS_KSK_SYNC) - chua tung day -> NULL
    SYN.ID                      AS SYNC_ID,
    NVL(SYN.SYNC_RESULT_TYPE, 0) AS SYNC_RESULT_TYPE,  -- 0 = Chua dong bo
    SYN.SYNC_TIME,
    SYN.SYNC_FAILD_REASON,
    SYN.TRANSACTION_CODE,
    SYN.REGISTRATION_NO
FROM KSK_BASE K
JOIN HIS_SERVICE_REQ SERE ON K.SERVICE_REQ_ID = SERE.ID
LEFT JOIN V_HIS_ROOM EXRO  ON SERE.EXECUTE_ROOM_ID = EXRO.ID
LEFT JOIN HIS_KSK_SYNC SYN ON SYN.KSK_TYPE_ID  = K.KSK_TYPE_ID
                          AND SYN.KSK_RECORD_ID = K.KSK_RECORD_ID
                          AND SYN.IS_ACTIVE = 1;
ALTER VIEW V_HIS_KSK_SYNC
ADD CONSTRAINT V_HIS_KSK_SYNC_ PRIMARY KEY
(
  KSK_TYPE_ID,
  KSK_RECORD_ID
)
DISABLE;
