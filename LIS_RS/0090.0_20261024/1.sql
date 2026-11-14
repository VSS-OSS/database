INSERT INTO LIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, IS_ACTIVE, IS_DELETE)
SELECT 'LIS.LIS_SAMPLE.TAKE_SAMPLE.DEFAULT_FOCUS_FIELD', NULL, NULL,
'Màn Lấy mẫu bệnh phẩm: ô nhận con trỏ mặc định khi mở màn, sau mỗi lần nạp lại danh sách và khi nhấn F1/F2.' || CHR(13) || CHR(10) ||
'1 = Mã y lệnh; 2 = Mã điều trị; 3 = Barcode; 4 = Từ khóa tìm kiếm. Trống hoặc giá trị khác = Mã điều trị (mặc định).' || CHR(13) || CHR(10) ||
'Đổi giá trị xong cần mở lại màn hoặc đăng nhập lại máy trạm để có hiệu lực.',
1, 0
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM LIS_CONFIG WHERE KEY = 'LIS.LIS_SAMPLE.TAKE_SAMPLE.DEFAULT_FOCUS_FIELD');
COMMIT;