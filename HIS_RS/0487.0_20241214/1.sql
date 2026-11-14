INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.ExamServiceReqExecute.IsCheckHeinCard', '1', 
'Check thẻ BHYT tại Xử lý yêu cầu khám/cls/pttt'|| CHR(13) || CHR(10) ||
'- 1: Kiểm tra' || CHR(13) || CHR(10) ||
'- Khác 1: Không kiểm tra', '01143',  'HIS.Desktop.Plugins.ExecuteRoom'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ExamServiceReqExecute.IsCheckHeinCard');