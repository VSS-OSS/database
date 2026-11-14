INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.IsAllowSignaturePrint.ModuleLinks', '', 
'Cho phép khai báo các module luôn thực hiện ký văn bản khi in(ẩn check ký nếu có). Các module ngăn các nhau bởi dấu phẩy', '01161',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.IsAllowSignaturePrint. ModuleLinks');
COMMIT;
