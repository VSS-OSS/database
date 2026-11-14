INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.ImpMestCreate.ApplyServicePatyPrice', '', 
'Giá trị 1 : Áp dụng chính sách giá bán khai báo tại danh mục loại thuốc/vật tư khi không tích "Bán bằng giá nhập"'|| CHR(13) || CHR(10) ||
'- Khác 1: Không áp dụng', '01268',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ImpMestCreate.ApplyServicePatyPrice');
COMMIT;
