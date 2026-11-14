INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.ExecuteRoom.MustSignBeforeStart', '', 
'Bắt buộc ký văn bản yêu cầu trước khi bắt đầu xử lý dịch vụ'|| CHR(13) || CHR(10) ||
'- Giá trị 1: bắt buộc' || CHR(13) || CHR(10) ||
'- Khác 1: không bắt buộc', '01191',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ExecuteRoom.MustSignBeforeStart');
COMMIT;