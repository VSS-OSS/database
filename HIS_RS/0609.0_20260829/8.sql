INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.ExamServiceReqExecute.PrinMps000062', '',
'Xử lý khám nếu Bấm tạo nhanh tờ điều trị thực hiện in mps000062.' || CHR(13) || CHR(10) ||
'Giá trị 1: In mps62',
'01396', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ExamServiceReqExecute.PrinMps000062');
COMMIT;