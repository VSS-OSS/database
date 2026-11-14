INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.ExamServiceReqExecute.RequiredAddressOption', '', 
'Cấu hình bắt buộc bệnh nhân có thông tin tỉnh, huyện, xã mới cho phép lưu xử lý khám'|| CHR(13) || CHR(10) ||
'1 - Bắt buộc' || CHR(13) || CHR(10) ||
'Khác 1 - Không bắt buộc', '01083',  'HIS.Desktop.Plugins.ExamServiceReqExecute'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ExamServiceReqExecute.RequiredAddressOption');
