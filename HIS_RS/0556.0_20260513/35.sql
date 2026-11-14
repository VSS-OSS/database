INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_BED_LOG.AUTO_DELETE_WHEN_DELETE_SERVICE_REQ', '',
'Cấu hình tự động xóa HIS_BED_LOG khi xóa HIS_SERVICE_REQ (y lệnh giường).'|| CHR(13) || CHR(10) ||
' - 1: Xóa y lệnh sẽ xóa luôn toàn bộ log nằm giường đã được tạo từ y lệnh đó.' || CHR(13) || CHR(10) ||
' - khác 1: Chỉ xóa y lệnh, HIS_BED_LOG được giữ lại. Lưu ý: Bật khi viện muốn dữ liệu sạch tự động; tắt khi cần giữ lịch sử nằm giường để truy vết hoặc đối soát BHYT.', '01288',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_BED_LOG.AUTO_DELETE_WHEN_DELETE_SERVICE_REQ');
COMMIT;