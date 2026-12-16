INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.Transaction.IsShowHeinCardNumberFind',
       '',
       '0',
       'Màn Viện phí: hiện ô tìm kiếm theo Số thẻ BHYT trên hàng ô mã (sau ô Số vào viện).' || CHR(13) || CHR(10) ||
       '- 1: Hiện ô Số thẻ BHYT. Nhập đủ 15/17 ký tự hoặc 10 số cuối của thẻ, hoặc quét mã QR thẻ BHYT, rồi Enter để tìm hồ sơ theo số thẻ (kết hợp các điều kiện lọc khác), danh sách sắp xếp theo thời gian vào giảm dần.' || CHR(13) || CHR(10) ||
       '- Khác 1 hoặc để trống: Ẩn ô, như hiện tại.',
       '01501',
       'HIS.Desktop.Plugins.Transaction',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Transaction.IsShowHeinCardNumberFind');
COMMIT;
