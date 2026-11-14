INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.HIS_EXP_MEST.BCS.APPROVE.IS_AUTO_UNCHECK_OUT_OF_STOCK', NULL,
'Tự động bỏ tích thuốc/vật tư có số lượng duyệt <= 0 khi duyệt bù cơ số tủ trực' || CHR(13) || CHR(10) ||
'- 1: Tự động bỏ tích thuốc/vật tư có số lượng duyệt <= 0 (kho xuất hết khả dụng hoặc yêu cầu lẻ nhưng không cho xuất lẻ), lưu không cần thông báo' || CHR(13) || CHR(10) ||
'- Khác 1: Giữ nguyên như hiện tại: hệ thống báo "Số lượng duyệt phải lớn hơn 0"', '01487', 'HIS.Desktop.Plugins.ApproveExpMestBCS'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.HIS_EXP_MEST.BCS.APPROVE.IS_AUTO_UNCHECK_OUT_OF_STOCK');

COMMIT;