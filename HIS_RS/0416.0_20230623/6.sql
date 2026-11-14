INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.HisExportMestMedicine.ApprovalOrExpOrImpLoginNameOption', '1', 
'Cấu hình có cho phép tài khoản đăng nhập là người duyệt thì được phép huỷ duyệt hoặc người thực xuất thì được phép huỷ thực xuất hoặc người thực nhập thì được phép huỷ thực nhập không?'|| CHR(13) || CHR(10) ||
'- 1: Cho phép.' || CHR(13) || CHR(10) ||
'- Khác 1: Không cho phép', '01050',  'HIS.Desktop.Plugins.HisImportMestMedicine, HIS.Desktop.Plugins.HisExportMestMedicine'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.HisExportMestMedicine.ApprovalOrExpOrImpLoginNameOption');

