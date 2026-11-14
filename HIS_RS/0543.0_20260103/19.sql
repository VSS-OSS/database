INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.ImpMestCreate.IsWarningDifferenceSupplier', '',
'Mô tả: Cấu hình cảnh bảo nhập thuốc khác nhà cung cấp trong danh mục loại thuốc/ vật tư'|| CHR(13) || CHR(10) ||
'1: Cảnh báo' || CHR(13) || CHR(10) ||
'Khác 1: Không cảnh báo', '01238',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ImpMestCreate.IsWarningDifferenceSupplier');
COMMIT;