INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.ExamServiceReqExecute.IsRequiredTemperatureOption', '', 
'Cấu hình tùy chọn nhập Nhiệt độ tại màn hình “Xử lý khám”'|| CHR(13) || CHR(10) ||
'- 1: Bắt buộc nhập với bệnh nhân dưới 16 tuổi' || CHR(13) || CHR(10) ||
'- 0: Không bắt buộc', '01063',  'HIS.Desktop.Plugins.ExamServiceReqExecute'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ExamServiceReqExecute.IsRequiredTemperatureOption');