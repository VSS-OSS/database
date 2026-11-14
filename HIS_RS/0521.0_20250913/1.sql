INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.AssignPrescription.TutorialFormatSoNgay', '',
'Cấu hình định dạng liều dùng của thuốc thay đổi trong ngày theo từng lần sử dụng:'|| CHR(13) || CHR(10) ||
'1: có Số ngày' || CHR(13) || CHR(10) ||
'Khác 1: không có Số ngày', '01189',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescription.TutorialFormatSoNgay');
COMMIT;