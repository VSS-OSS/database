INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.ExamServiceReqExecute.InHospitalizationReasonRequired', '', 
'Cấu hình bắt buộc nhập lý do nhập viện khi xử trí khám hay không.'|| CHR(13) || CHR(10) ||
'- 1: Bắt buộc nhập' || CHR(13) || CHR(10) ||
'- Khác 1: Không bắt buộc', '01038',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ExamServiceReqExecute.InHospitalizationReasonRequired');

COMMIT;