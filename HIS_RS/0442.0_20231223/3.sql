INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.HIS_IMP_MEST.IDENTITY_MATERIAL_OPTION', '0', 
'Tùy chọn nghiệp vụ nhập số seri khi nhập vật tư quản lý đích danh hoặc vật tư tái sử dụng'|| CHR(13) || CHR(10) ||
'- 1: Nhập số seri tại thời điểm tạo phiếu nhập' || CHR(13) || CHR(10) ||
'- 2: Nhập số seri tại thời điểm thực nhập', '1011',  'HIS.Desktop.Plugins.ImpMestCreate,HIS.Desktop.Plugins.HisImportMestMedicine'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_IMP_MEST.IDENTITY_MATERIAL_OPTION');