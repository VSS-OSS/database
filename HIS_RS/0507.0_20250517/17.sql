INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.AI.ConnectionInfo', '', 
'Khai báo thông tin kết nối hệ thống AI hỗ trợ chẩn đoán.'|| CHR(13) || CHR(10) ||
'Ví dụ: https://aitest.onelink.vn/api/v1/medi/analyze-multiple-images', '01165',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.AI.ConnectionInfo');
COMMIT;