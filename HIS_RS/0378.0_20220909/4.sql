INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.ExamServiceReqExecute.DisablePartExamByExecutor', '', 
'Cấu hình không cho phép sửa thông tin khám bộ phận do bác sĩ khác thực hiện' || CHR(13) || CHR(10) || 
'- 1: không cho phép sửa' || CHR(13) || CHR(10) || 
'Khác 1: cho phép sửa', 'HIS.Desktop.Plugins.ExamServiceReqExecute');

COMMIT;