INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.Register.WarningInvalidCheckHistoryHeinCard', '', 
'Cấu hình cảnh báo khi tiếp đón thẻ BHYT có thông tin kiểm tra thẻ chưa ra viện'|| CHR(13) || CHR(10) ||
'- 1: Cảnh báo' || CHR(13) || CHR(10) ||
'- Khác 1: Không cảnh báo', '01148',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Register.WarningInvalidCheckHistoryHeinCard');
COMMIT;