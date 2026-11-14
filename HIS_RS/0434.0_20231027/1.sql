INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.TreatmentList.IsRequiredReasonWhenOpenTreatment', '', 
'- 1: Bắt buộc nhập lý do mở điều trị'|| CHR(13) || CHR(10) ||
'- Khác: Không bắt buộc', '01071',  'HIS.Desktop.Plugins.TreatmentList'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.TreatmentList.IsRequiredReasonWhenOpenTreatment');
