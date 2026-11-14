INSERT INTO LIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION) 
SELECT 'LIS.LIS_SAMPLE.IS_SEND_SAMPLE_STT_CODES', '01, 02, 03, 05, 06', 
'Khai báo các mã trạng thái của mẫu bệnh phẩm (SAMPLE_STT_CODE) cho phép gửi sang máy xét nghiệm. Danh sách các mã khai báo cách nhau bằng dấu phẩy. '|| CHR(13) || CHR(10) ||
'Chỉ được nhập các mã sau : 01 (Chưa lấy mẫu), 02 (Đã lấy mẫu), 03 (Có kết quả), 05 (Chấp nhận mẫu), 06 (Từ chối nhận mẫu) '
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM LIS_CONFIG WHERE KEY = 'LIS.LIS_SAMPLE.IS_SEND_SAMPLE_STT_CODES');