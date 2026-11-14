INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.TreatmentFinish.IsRequiredPathologicalProcessTransferPatientBHYT', '', 
'Bắt buộc nhập quá trình bệnh lý đối với bệnh nhân bhyt khi xử lý chuyển viện không'|| CHR(13) || CHR(10) ||
'- 1- có' || CHR(13) || CHR(10) ||
'- khác 1 -không', '01183',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.TreatmentFinish.IsRequiredPathologicalProcessTransferPatientBHYT');
COMMIT;