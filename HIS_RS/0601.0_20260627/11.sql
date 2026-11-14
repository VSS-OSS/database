INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.BedHistory.UseTime', '',
'Mô tả: Hiển thị thời gian thực hiện (là thời gian dự trù) trong màn lịch sử giường'|| CHR(13) || CHR(10) ||
'1 - Hiển thị' || CHR(13) || CHR(10) ||
'Khác 1 - Ẩn', '01315',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.BedHistory.UseTime');
COMMIT;