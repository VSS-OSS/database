INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.ResultTimeMustBeGreaterThanEndTime', '',
'Cấu hình tùy chọn chặn khi thời gian đọc kết quả nhỏ hơn thời gian kết thúc:'|| CHR(13) || CHR(10) ||
'- 1: Chặn ' || CHR(13) || CHR(10) ||
'- Khác 1, 2: không chặn.', '01286',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ResultTimeMustBeGreaterThanEndTime');
COMMIT;