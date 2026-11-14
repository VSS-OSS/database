INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.ExecuteRoom.FilterByParentService', '',
'Cho phép lọc theo dịch vụ  cha  hay không: '|| CHR(13) || CHR(10) ||
'1-  lọc theo dịch vụ cha' || CHR(13) || CHR(10) ||
'Khác 1- lọc theo dịch vụ con', '01264',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ExecuteRoom.FilterByParentService');
COMMIT;