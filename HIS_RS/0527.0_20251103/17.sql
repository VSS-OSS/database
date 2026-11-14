INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.ExamServiceReqExecute.IsEnableEditStartTime', '',
'Có hiển thị thời gian bắt đầu cho phép người dùng sửa không' || CHR(13) || CHR(10) ||
'1- có' || CHR(13) || CHR(10) ||
'Khác 1- không',
'01206',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ExamServiceReqExecute.IsEnableEditStartTime');
COMMIT;