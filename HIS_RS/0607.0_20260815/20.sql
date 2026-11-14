INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.ExamServiceReqExecute.CheckDepaDocument.Hospitalization', 
'',
'Giá trị key là các mã khoa cách nhau bới dấu | kiểm tra nếu key khác null và giá trị key có mã khoa hiện tại thì thực hiện kiểm tra bn có văn bản chưa hoàn thiện không nếu có thì chặn ngược lại thì không',
'01381',
''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ExamServiceReqExecute.CheckDepaDocument.Hospitalization');
commit;