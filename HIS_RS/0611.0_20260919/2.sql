INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
'MOS.HIS_SERVICE_REQ.DEFAULT_BED_BY_LAST_ASSIGNED',
'',
'Mặc định giường theo lần chỉ định gần nhất trong buồng bệnh người bệnh đang nằm, cảnh báo khi chọn giường khác và chặn khi giường đã đủ số người nằm tối đa. Áp dụng cho chức năng Chỉ định dịch vụ giường.' || CHR(13) || CHR(10) ||
'1 = Bật: tự điền sẵn giường được chỉ định gần nhất trong buồng đang nằm; danh sách giường chỉ hiển thị giường thuộc buồng người bệnh đang nằm; chọn giường khác thì cảnh báo xác nhận; giường đã đủ số người nằm tối đa (cột MAX_CAPACITY của bảng HIS_BED) thì chặn không cho lưu.' || CHR(13) || CHR(10) ||
'Khác 1 hoặc để trống = Tắt (mặc định), giữ nguyên hành vi hiện tại.' || CHR(13) || CHR(10) ||
'Lưu ý: giường chưa khai báo MAX_CAPACITY thì không bị chặn.',
'01412', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERVICE_REQ.DEFAULT_BED_BY_LAST_ASSIGNED');
COMMIT;
