INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.TreatmentFinish.WarningHeinPatientTypeCode', '1', 
'Cấu hình kiểm tra Mã đối tượng của hồ sơ khi kết thúc điều trị'|| CHR(13) || CHR(10) ||
'- 1: Cảnh báo' || CHR(13) || CHR(10) ||
'- 2: Cảnh báo nếu không nhập' || CHR(13) || CHR(10) ||
'- 3: Chặn nếu không nhập' || CHR(13) || CHR(10) ||
'- Khác 1,2,3: Không chặn, cảnh báo', '01184',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.TreatmentFinish.WarningHeinPatientTypeCode');
COMMIT;