INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.IsCheckServiceFollowWhenOut', '0', 
'Cấu hình kiểm tra dịch vụ đi kèm của hồ sơ khi xuất viện, chuyển khoa'|| CHR(13) || CHR(10) ||
'1: Kiểm tra' || CHR(13) || CHR(10) ||
'Khác 1: Không kiểm tra', '01173',  'HIS.Desktop.Plugins.AssignService'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.IsCheckServiceFollowWhenOut');

COMMIT;