INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.QD_130_BYT.XML2.LIEU_DUNG_LAY_NGUYEN_VAN', '0',
'Cấu hình trường liều dùng trên XML bảng 2 QĐ 130 lấy nguyên văn nội dung người dùng nhập.' || CHR(13) || CHR(10) ||
'1: lấy ĐÚNG NGUYÊN VĂN nội dung Hướng dẫn sử dụng đã lưu trên dòng thuốc, không nối thêm hậu tố.' || CHR(13) || CHR(10) ||
'Khác 1 (hoặc chưa cấu hình): giữ nguyên nội dung XML hiện tại.' || CHR(13) || CHR(10) ||
'Chỉ khai báo/bật cho đơn vị có nhu cầu; viện khác không khai báo thì XML không thay đổi.',
'01355', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.QD_130_BYT.XML2.LIEU_DUNG_LAY_NGUYEN_VAN');
COMMIT;
