INSERT INTO LIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION) 
SELECT 'LIS.CONNECTIONTEST.SAMPLE_TIME_OR_APPROVAL_TIME', '', 
'Cấu hình khai báo mốc thời gian (lấy mẫu hoặc duyệt mẫu) để tính Thời gian hẹn trả kết quả xét nghiệm: '|| CHR(13) || CHR(10) ||
'Giá trị 1: Thời gian duyệt mẫu + Thời gian dự kiến = Thời gian hẹn trả'|| CHR(13) || CHR(10) ||
'Giá trị khác 1: Thời gian lấy mẫu + Thời gian dự kiến = Thời gian hẹn trả (mặc định)'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM LIS_CONFIG WHERE KEY = 'LIS.CONNECTIONTEST.SAMPLE_TIME_OR_APPROVAL_TIME');
COMMIT;