-- =====================================================================
-- 2.7 View V_HIS_KSK_PROFILE  (khung tham khao V_HIS_KSK_SYNC)
-- BANG CHINH = HIS_KSK_PROFILE: moi dong = 1 ho so KSK; ID = HIS_KSK_PROFILE.ID (khong null).
--   - Trang thai day (SYNC_*)              : lay TRUC TIEP tren HIS_KSK_PROFILE
--   - Loai KSK / Ma ban ghi KSK / Ket luan : LEFT JOIN cac bang KSK theo loai (qua SERVICE_REQ_ID)
--   - Benh nhan / Luot dieu tri / Phong    : LEFT JOIN HIS_SERVICE_REQ (+ V_HIS_ROOM)
-- Luu y: profile chua co ban ghi -> view tra 0 dong (dung ban chat khi profile la bang chinh).
-- ĐA BO cot "Ket luan (text)" -> KHONG dung HIS_KSK_GENERAL.CONCLUSION_ICD_NAME (chay khong can ALTER).
-- CREATE OR REPLACE: DE LEN view cu (0604.0\9.sql).
-- =====================================================================
CREATE OR REPLACE VIEW HIS_RS.V_HIS_KSK_PROFILE AS
WITH KSK_BASE AS
(
    -- Lai xe -> 3 (bang rieng, khong co cot KSK_TYPE_ID)
    SELECT 3 AS KSK_TYPE_ID,
           D.ID AS KSK_RECORD_ID, D.KSK_DRIVER_CODE AS KSK_RECORD_CODE,
           D.SERVICE_REQ_ID, D.CONCLUSION_TIME,
           D.CONCLUDER_USERNAME, D.CONCLUDER_LOGINNAME
    FROM HIS_KSK_DRIVER D
    WHERE D.IS_ACTIVE = 1 AND D.CONCLUSION_TIME IS NOT NULL
    UNION ALL
    -- Nhom theo tuoi / tong quat -> DOC KSK_TYPE_ID do FE set (1,2,6-17...)
    SELECT G.KSK_TYPE_ID,
           G.ID, G.KSK_GENERAL_CODE, G.SERVICE_REQ_ID,
           G.CONCLUSION_TIME,
           G.CONCLUDER_USERNAME, G.CONCLUDER_LOGINNAME
    FROM HIS_KSK_GENERAL G
    WHERE G.IS_ACTIVE = 1 AND G.CONCLUSION_TIME IS NOT NULL
    UNION ALL
    -- Lai xe dinh ky -> 3 (cung nhom lai xe); bang khong co cot concluder -> NULL
    SELECT 3,
           P.ID, P.KSK_PERIOD_DRIVER_CODE, P.SERVICE_REQ_ID,
           P.CONCLUSION_TIME,
           CAST(NULL AS VARCHAR2(200)), CAST(NULL AS VARCHAR2(50))
    FROM HIS_KSK_PERIOD_DRIVER P
    WHERE P.IS_ACTIVE = 1 AND P.CONCLUSION_TIME IS NOT NULL
)
SELECT
    -- ==== 10 cot base: LAY TU HIS_KSK_PROFILE (bang chinh, ID luon co) ====
    PRO.ID,
    PRO.CREATE_TIME,
    PRO.MODIFY_TIME,
    PRO.CREATOR,
    PRO.MODIFIER,
    PRO.APP_CREATOR,
    PRO.APP_MODIFIER,
    PRO.IS_ACTIVE,
    PRO.IS_DELETE,
    PRO.GROUP_CODE,
    -- ==== Loai KSK (tu ban ghi KSK theo loai - LEFT JOIN) ====
    CAST(K.KSK_TYPE_ID AS NUMBER(19)) AS KSK_TYPE_ID,
    CASE K.KSK_TYPE_ID
        WHEN 1  THEN N'Nguoi 6-<18 tuoi'
        WHEN 2  THEN N'Nguoi >=18 tuoi'
        WHEN 3  THEN N'Lai xe'
        WHEN 4  THEN N'Nhan vien duong sat'
        WHEN 5  THEN N'Thuyen vien'
        WHEN 6  THEN N'Tre 0-<2 thang'
        WHEN 7  THEN N'Tre 2-3 thang'
        WHEN 8  THEN N'Tre 4-6 thang'
        WHEN 9  THEN N'Tre 7-9 thang'
        WHEN 10 THEN N'Tre 10-12 thang'
        WHEN 11 THEN N'Tre 13-18 thang'
        WHEN 12 THEN N'Tre 19-<24 thang'
        WHEN 13 THEN N'Tre 2-<6 tuoi'
        WHEN 14 THEN N'Hoc sinh mam non (3 thang-<6 tuoi)'
        WHEN 15 THEN N'Hoc sinh lop 1-5'
        WHEN 16 THEN N'Hoc sinh lop 6-9'
        WHEN 17 THEN N'Hoc sinh lop 10-12'
        ELSE NULL
    END AS KSK_TYPE_NAME,
    -- ==== ID / ma ban ghi KSK theo loai ====
    K.KSK_RECORD_ID,
    K.KSK_RECORD_CODE,
    -- ==== Luot dieu tri / Y lenh (HIS_SERVICE_REQ) ====
    PRO.SERVICE_REQ_ID,
    SERE.SERVICE_REQ_CODE,
    SERE.TREATMENT_ID AS TDL_TREATMENT_ID,
    SERE.TDL_TREATMENT_CODE,
    SERE.EXECUTE_ROOM_ID,
    EXRO.ROOM_CODE AS EXECUTE_ROOM_CODE,
    EXRO.ROOM_NAME AS EXECUTE_ROOM_NAME,
    -- ==== Thong tin benh nhan (HIS_SERVICE_REQ) ====
    SERE.TDL_PATIENT_CODE,
    SERE.TDL_PATIENT_NAME,
    SERE.TDL_PATIENT_DOB,
    SERE.TDL_PATIENT_GENDER_ID,
    SERE.TDL_PATIENT_GENDER_NAME,
    -- ==== Ngay ket luan / Nguoi ket luan (KHONG lay noi dung ket luan text) ====
    K.CONCLUSION_TIME,
    K.CONCLUDER_USERNAME,
    K.CONCLUDER_LOGINNAME,
    -- ==== Trang thai day (HIS_KSK_PROFILE) ====
    NVL(PRO.SYNC_RESULT_TYPE, 1) AS SYNC_RESULT_TYPE,   -- chua day = 1 (Chua dong bo); mien {1,2,3}
    PRO.SYNC_TIME,
    PRO.SYNC_FAILD_REASON,
    PRO.TRANSACTION_CODE
FROM HIS_KSK_PROFILE PRO
LEFT JOIN HIS_SERVICE_REQ SERE ON PRO.SERVICE_REQ_ID = SERE.ID
LEFT JOIN V_HIS_ROOM EXRO ON SERE.EXECUTE_ROOM_ID = EXRO.ID
LEFT JOIN (
    SELECT KB.KSK_TYPE_ID, KB.KSK_RECORD_ID, KB.KSK_RECORD_CODE, KB.SERVICE_REQ_ID,
           KB.CONCLUSION_TIME, KB.CONCLUDER_USERNAME, KB.CONCLUDER_LOGINNAME,
           ROW_NUMBER() OVER (PARTITION BY KB.SERVICE_REQ_ID
                              ORDER BY KB.CONCLUSION_TIME DESC, KB.KSK_RECORD_ID DESC) AS RN
    FROM KSK_BASE KB
) K ON K.SERVICE_REQ_ID = PRO.SERVICE_REQ_ID
   AND K.RN = 1
WHERE PRO.IS_ACTIVE = 1;
