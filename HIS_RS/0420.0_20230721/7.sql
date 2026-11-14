INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.HIS_TREATMENT.IS_REQUIRED_MR_SUMMARY_DETAIL_WHEN_STORE', '0', 
'Bắt buộc phòng KHTH kiểm tra đạt bảng kiểm thực hiện quy chế hồ sơ bệnh án thì mới cho phép tạo và lưu bệnh án trong chức năng Tủ bệnh án (mới):'|| CHR(13) || CHR(10) ||
'- 1: Bắt buộc phòng KHTH kiểm tra đạt bảng kiểm thực hiện quy chế hồ sơ bệnh án.' || CHR(13) || CHR(10) ||
'- khác 1: không bắt buộc phòng KHTH kiểm tra đạt bảng kiểm thực hiện quy chế hồ sơ bệnh án.', '01060',  'HIS.Desktop.Plugins.MedicalStoreV2'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TREATMENT.IS_REQUIRED_MR_SUMMARY_DETAIL_WHEN_STORE');
