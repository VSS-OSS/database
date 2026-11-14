-- ============================================================
-- View: V_HIS_ECDS_DISEASE_CASE
-- Ca bệnh ECDS kèm thông tin bệnh nhân/điều trị lấy từ HIS_TREATMENT.
-- Dùng cho màn danh sách (hiển thị BN, mã ĐT, ICD... không cần join thủ công).
-- ============================================================
CREATE OR REPLACE VIEW V_HIS_ECDS_DISEASE_CASE AS
SELECT
    e.*,
    t.TREATMENT_CODE          AS TREATMENT_CODE,        -- Mã điều trị
    t.PATIENT_ID          AS PATIENT_ID,            -- Mã BN (HIS_PATIENT.ID)
    t.TDL_PATIENT_CODE        AS PATIENT_CODE,          -- Mã bệnh nhân
    t.TDL_PATIENT_NAME        AS PATIENT_NAME,          -- Họ tên bệnh nhân
    t.TDL_PATIENT_DOB         AS PATIENT_DOB,           -- Ngày sinh (yyyyMMddHHmmss)
    t.TDL_PATIENT_GENDER_ID   AS PATIENT_GENDER_ID,     -- ID giới tính (HIS_GENDER)
    t.TDL_PATIENT_GENDER_NAME AS PATIENT_GENDER_NAME,   -- Tên giới tính
    t.ICD_CODE                AS TREATMENT_ICD_CODE,     -- Mã ICD điều trị
    t.ICD_NAME                AS TREATMENT_ICD_NAME,     -- Tên ICD điều trị
    t.IN_TIME                 AS TREATMENT_IN_TIME,      -- Thời gian vào (yyyyMMddHHmmss)
    t.OUT_TIME                AS TREATMENT_OUT_TIME,     -- Thời gian ra (yyyyMMddHHmmss)
    -- Định danh & nhân khẩu bệnh nhân (V_HIS_PATIENT)
    p.FIRST_NAME              AS PATIENT_FIRST_NAME,     -- Tên
    p.LAST_NAME               AS PATIENT_LAST_NAME,      -- Họ + tên đệm
    p.IS_HAS_NOT_DAY_DOB      AS PATIENT_NO_DAY_DOB,     -- 1 = chỉ có năm sinh
    p.GENDER_CODE             AS PATIENT_GENDER_CODE,    -- Mã giới tính
    -- Giấy tờ tùy thân
    p.CCCD_NUMBER             AS PATIENT_CCCD,           -- -> CCCD
    p.CCCD_DATE               AS PATIENT_CCCD_DATE,      -- Ngày cấp CCCD (yyyyMMddHHmmss)
    p.CCCD_PLACE              AS PATIENT_CCCD_PLACE,     -- Nơi cấp CCCD
    p.PHONE            AS PATIENT_PHONE,          -- -> DIENTHOAI
    -- Dân tộc / nghề nghiệp
    p.ETHNIC_CODE             AS PATIENT_ETHNIC_CODE,    -- -> DANTOC_ID (danh mục dantoc)
    p.ETHNIC_NAME             AS PATIENT_ETHNIC_NAME,
    p.CAREER_CODE             AS PATIENT_CAREER_CODE,    -- -> NGHENGHIEP_ID (danh mục nghenghiep)
    p.CAREER_NAME             AS PATIENT_CAREER_NAME,
    -- Địa chỉ HIỆN NAY (HT_*) -> TINH_ID / XA_ID / DIACHI
    p.HT_PROVINCE_CODE        AS CUR_PROVINCE_CODE,      -- GSO tỉnh hiện nay -> TINH_ID
    p.HT_PROVINCE_NAME        AS CUR_PROVINCE_NAME,
    p.HT_DISTRICT_CODE        AS CUR_DISTRICT_CODE,      -- Huyện (tham khảo)
    p.HT_DISTRICT_NAME        AS CUR_DISTRICT_NAME,
    p.HT_COMMUNE_CODE         AS CUR_COMMUNE_CODE,       -- GSO xã hiện nay -> XA_ID
    p.HT_COMMUNE_NAME         AS CUR_COMMUNE_NAME,
    p.HT_ADDRESS              AS CUR_ADDRESS,            -- -> DIACHI (số nhà/đường)
    p.VIR_HT_ADDRESS          AS CUR_FULL_ADDRESS,       -- Địa chỉ hiện nay đầy đủ (hiển thị)
    -- Địa chỉ THƯỜNG TRÚ -> *_THUONGTRU
    p.PROVINCE_CODE           AS PERM_PROVINCE_CODE,     -- GSO tỉnh thường trú
    p.PROVINCE_NAME           AS PERM_PROVINCE_NAME,
    p.DISTRICT_CODE           AS PERM_DISTRICT_CODE,     -- Huyện (tham khảo)
    p.DISTRICT_NAME           AS PERM_DISTRICT_NAME,
    p.COMMUNE_CODE            AS PERM_COMMUNE_CODE,      -- GSO xã thường trú
    p.COMMUNE_NAME            AS PERM_COMMUNE_NAME,
    p.ADDRESS                 AS PERM_ADDRESS,           -- -> DIACHI_THUONGTRU (số nhà/đường)
    p.VIR_ADDRESS             AS PERM_FULL_ADDRESS       -- Địa chỉ thường trú đầy đủ (hiển thị)
FROM HIS_ECDS_DISEASE_CASE e
JOIN HIS_TREATMENT t ON t.ID = e.TREATMENT_ID
JOIN V_HIS_PATIENT p ON p.ID = t.PATIENT_ID;