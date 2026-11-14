INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.PACS.SERVICE_TIME.OPTION', '',
'Chọn nơi ghi nhận thời gian thực hiện dịch vụ khi hệ thống PACS trả kết quả về.' || CHR(13) || CHR(10) ||
'0 hoặc để trống: giữ thời gian đang có trên HIS, chỉ nhận thời gian của PACS khi HIS còn để trống.' || CHR(13) || CHR(10) ||
'1: lấy thời gian của PACS, ghi đè lên thời gian đang có trên HIS. Nếu PACS không gửi thời gian thì vẫn giữ nguyên của HIS. Đặt 1 khi bệnh viện lấy giờ trên máy chụp làm chuẩn.' || CHR(13) || CHR(10) ||
'Áp dụng cho thời gian bắt đầu, thời gian kết thúc và thời gian đọc kết quả. Ghi chú luôn giữ của HIS, không phụ thuộc tùy chọn này.' || CHR(13) || CHR(10) ||
'Chỉ có tác dụng với hệ thống PACS tích hợp theo chuẩn FHIR.',
'01394', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.PACS.SERVICE_TIME.OPTION');
COMMIT;