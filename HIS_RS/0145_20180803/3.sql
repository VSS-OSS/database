UPDATE HIS_ALLERGENIC AC 
SET AC.TDL_PATIENT_ID = (SELECT T.PATIENT_ID FROM HIS_ALLERGY_CARD ACD JOIN HIS_TREATMENT T ON T.ID = ACD.TREATMENT_ID WHERE ACD.ID = AC.ALLERGY_CARD_ID)
WHERE AC.TDL_PATIENT_ID IS NULL;

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION)
VALUES ('MOS.HIS_TREATMENT.IS_USING_LASTEST_ICD', '0', '1: Khi chỉ định dịch vụ, tự động lấy thông tin ICD của lần điều trị gần nhất trong trường hợp hồ sơ chưa có thông tin ICD và không tiếp đón bằng mã hẹn khám. Khác 1: Không tự động');
