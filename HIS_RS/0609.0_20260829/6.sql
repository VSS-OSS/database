INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.RegisterExamKiosk.IsAllowRegisterMultiExam', '',
'Cấu hình Bật/tắt tính năng và số công khám mỗi lượt khi đăng ký khám tại kiosk.' || CHR(13) || CHR(10) ||
'Giá trị 1: bật tính năng',
'01394', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.RegisterExamKiosk.IsAllowRegisterMultiExam');
COMMIT;