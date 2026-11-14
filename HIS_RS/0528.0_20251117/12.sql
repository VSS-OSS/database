INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.HIS_SERVICE_REQ.ASSIGN_SIMULTANEITY_OPTION', '', 
'Cấu hình cho phép kiểm tra thời gian chỉ định trùng thời gian y lệnh của hồ sơ khác.'|| CHR(13) || CHR(10) ||
'- 1: Chặn thời gian chỉ định trùng thời gian y lệnh của hồ sơ khác và ngược lại' || CHR(13) || CHR(10) ||
'- 2: Cảnh báo thời gian chỉ định trùng thời gian y lệnh của hồ sơ khác và ngược lại' || CHR(13) || CHR(10) ||
'- Khác 1, 2: Không kiểm tra', '01209',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERVICE_REQ.ASSIGN_SIMULTANEITY_OPTION');
COMMIT;