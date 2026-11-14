INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.ExamServiceReqExecute.MPS000001_NGHE_AN', '', 
'Khám thêm ở xử lý khám in mps: '|| CHR(13) || CHR(10) ||
'- 1: MPS000001 ' || CHR(13) || CHR(10) ||
'- Khác 1: giữ nguyên MPS000071', '01411',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ExamServiceReqExecute.MPS000001_NGHE_AN');

COMMIT; 