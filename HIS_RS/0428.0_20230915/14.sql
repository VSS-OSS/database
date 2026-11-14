INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.HisExportMestMedicine.EnableButtonDelete', '1', 
'Cấu hình hiển thị nút Xóa phiếu xuất bán:'|| CHR(13) || CHR(10) ||
'- 1: Hiển thị với tài khoản là Quản trị, người tạo phiếu hoặc được phân quyền nút HIS000030' || CHR(13) || CHR(10) ||
'- 2: Chỉ hiển thị khi tài khoản được phân quyền nút HIS000030', '01068',  'HIS.Desktop.Plugins.HisExportMestMedicine'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.HisExportMestMedicine.EnableButtonDelete');
