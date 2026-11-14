INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.SurgServiceReqExecute.ExecuteRoleUserOption', '', 
'Cấu hình bắt buộc khai báo thông tin kíp theo thiết lập tài khoản - vai trò'
|| CHR(13) || CHR(10) || ' - 1: Bắt buộc khai báo tài khoản - vai trò'
|| CHR(13) || CHR(10) || ' - khác 1: Không bắt buộc khai báo tài khoản - vai trò',
'01128',
'HIS.Desktop.Plugins.SurgServiceReqExecute,HIS.Desktop.Plugins.ServiceExecute'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.SurgServiceReqExecute.ExecuteRoleUserOption');
COMMIT;