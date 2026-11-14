INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.MedicineMaterialTypeList.HeinServiceTypeColor', NULL,
'Màu chữ theo nhóm BHYT tại màn "Danh sách loại thuốc/vật tư" (tô cả dòng) và combo "Nhóm BHYT" tại màn "Tạo loại thuốc/vật tư".' || CHR(13) || CHR(10) ||
'Định dạng: <Màu 1>|<Màu 2>|<Màu 3>' || CHR(13) || CHR(10) ||
'- Màu 1: Thuốc trong danh mục / Vật tư trong danh mục' || CHR(13) || CHR(10) ||
'- Màu 2: Thuốc thanh toán theo tỷ lệ / Vật tư thanh toán theo tỷ lệ' || CHR(13) || CHR(10) ||
'- Màu 3: Vật tư thay thế' || CHR(13) || CHR(10) ||
'Màu ghi dạng mã hex (#0066CC) hoặc tên màu tiếng Anh (Blue, Green, Orange...).' || CHR(13) || CHR(10) ||
'Ví dụ:' || CHR(13) || CHR(10) ||
'- #0066CC|#008000|#FF8000 => trong danh mục: xanh dương; thanh toán theo tỷ lệ: xanh lá; vật tư thay thế: cam' || CHR(13) || CHR(10) ||
'- Blue|Green|Orange => tương tự, ghi bằng tên màu' || CHR(13) || CHR(10) ||
'- #0066CC||#FF8000 => bỏ trống vị trí 2 thì nhóm thanh toán theo tỷ lệ không tô màu' || CHR(13) || CHR(10) ||
'- #0066CC => chỉ tô màu nhóm trong danh mục' || CHR(13) || CHR(10) ||
'- Bỏ trống: không tô màu (như cũ)' || CHR(13) || CHR(10) ||
'Lưu ý: thuốc/vật tư ngoài danh mục hoặc chưa có nhóm BHYT giữ màu mặc định; dòng Dừng nhập và vật tư bị khóa giữ màu riêng như hiện tại, không bị đè.', '01486',
null
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.MedicineMaterialTypeList.HeinServiceTypeColor');
COMMIT;