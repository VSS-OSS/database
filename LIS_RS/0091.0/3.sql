
INSERT INTO LIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, IS_ACTIVE, IS_DELETE)
SELECT 'LIS.LIS_SAMPLE.TAKE_SAMPLE.IS_TUBE_BARCODE_BY_SAMPLE_TYPE', NULL, '0',
'Lấy mẫu và in barcode theo từng loại mẫu tại Kết nối xét nghiệm: mỗi loại mẫu một tem có mã riêng (mã ống), máy xét nghiệm quét mã ống chỉ nhận các xét nghiệm của ống đó.' || CHR(13) || CHR(10) ||
'1 = Bật; giá trị khác hoặc trống = Tắt (mặc định).' || CHR(13) || CHR(10) ||
'Chỉ có tác dụng khi barcode do LIS tự sinh (LIS.LIS_SAMPLE.IS_AUTO_CREATE_BARCODE = 1, LIS.LIS_SAMPLE.BARCODE_LENGTH > 0) và form Thông tin lấy mẫu đang bật (LIS.LIS_SAMPLE.TAKE_SAMPLE.IS_SHOW_FORM_SAMPLE_INFO = 1). Phải chạy script thêm cột LIS_SAMPLE_SERVICE.TUBE_BARCODE, TUBE_SAMPLE_TYPE_ID trước khi bật.' || CHR(13) || CHR(10) ||
'Đổi giá trị xong cần làm mới cấu hình LIS và đăng nhập lại máy trạm để có hiệu lực.',
1, 0
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM LIS_CONFIG WHERE KEY = 'LIS.LIS_SAMPLE.TAKE_SAMPLE.IS_TUBE_BARCODE_BY_SAMPLE_TYPE');
COMMIT;