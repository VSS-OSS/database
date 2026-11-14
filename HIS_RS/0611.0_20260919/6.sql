INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
'HIS.Desktop.Plugins.MedicineMaterialTypeList.IsShowHideGroupOption',
'',
'Hiển thị nhóm tuỳ chọn "Hiển thị: Tất cả / Ẩn dòng nhóm" trên màn hình Danh sách loại thuốc và Danh sách loại vật tư, cho phép xem danh mục dạng phẳng chỉ gồm dòng loại.' || CHR(13) || CHR(10) ||
'1 = Bật: hiển thị nhóm tuỳ chọn trên cả hai màn hình.' || CHR(13) || CHR(10) ||
'Khác 1 hoặc để trống = Tắt (mặc định), giữ nguyên hành vi hiện tại.',
'01415', 'HIS.Desktop.Plugins.MedicineType, HIS.Desktop.Plugins.MaterialType'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.MedicineMaterialTypeList.IsShowHideGroupOption');
COMMIT;