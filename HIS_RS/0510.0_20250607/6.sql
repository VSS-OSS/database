INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.TransDepartment.IsShowUnsignedDocument', '', 
'Hiển thị thông báo văn bản chưa ký hết khi thực hiển chuyển khoa'|| CHR(13) || CHR(10) ||
'1- Chặn'|| CHR(13) || CHR(10) ||
'2- Cảnh báo'
, '01170',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.TransDepartment.IsShowUnsignedDocument');
COMMIT;