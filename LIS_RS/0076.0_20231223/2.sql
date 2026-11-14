INSERT INTO LIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION) 
SELECT 'LIS.LIS_SAMPLE.IS_REQUIRED_APPROVE_SAMPLE', '', 
'Bắt buộc phải nhập “chấp nhận mẫu” mới được phép duyệt, trả kết quả xét nghiêm: '|| CHR(13) || CHR(10) ||
'1- Bắt buộc.'|| CHR(13) || CHR(10) ||
'Khác 1 -Không bắt buộc'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM LIS_CONFIG WHERE KEY = 'LIS.LIS_SAMPLE.IS_REQUIRED_APPROVE_SAMPLE');