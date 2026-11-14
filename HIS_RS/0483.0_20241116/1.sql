INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.EnterKskInfomantionVer2.DisablePartExamByExecutor', '', 
'Cấu hình không cho phép sửa thông tin khám bộ phận do bác sĩ khác thực hiện khi nhập thông tin khám sức khỏe'
|| CHR(13) || CHR(10) || 'Giá trị 1: không cho phép sửa'
|| CHR(13) || CHR(10) || 'Khác 1: cho phép sửa',
'01138',
'HIS.Desktop.Plugins.EnterKskInfomantionVer2'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.EnterKskInfomantionVer2.DisablePartExamByExecutor');
COMMIT;