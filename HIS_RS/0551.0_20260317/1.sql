INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.RegisterV2.ShowPreviousExamByMedicalOrder', '', 
'Thiết lập hiện thị danh sách các lần đăng ký khám trước đó của bệnh nhân theo y lệnh'|| CHR(13) || CHR(10) ||
'- 1: Áp dụng' || CHR(13) || CHR(10) ||
'- Khác 1: Không áp dụng', '01272',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.RegisterV2.ShowPreviousExamByMedicalOrder');
COMMIT;