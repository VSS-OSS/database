INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.RegisterV2.WarningHeinPatientTypeCode', '',
'Cấu hình kiểm tra đối tượng khám chữa bệnh khi tiếp đón bệnh nhân BHYT'|| CHR(13) || CHR(10) ||
'- 1: Chặn nếu không nhập' || CHR(13) || CHR(10) ||
'- 2: Cảnh báo nếu không nhập' || CHR(13) || CHR(10) ||
'- Khác 1,2: Không chặn, cảnh báo', '01190',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.RegisterV2.WarningHeinPatientTypeCode');
COMMIT;