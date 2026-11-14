INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.TreatmentFinish.IsCheckValueMaxlengthOption', '',
'Hiển thị cảnh báo khi nhập quá 4000 ký tự tại các trường quá trình bệnh lý, tóm tắt kết quả'|| CHR(13) || CHR(10) ||
'1: cảnh báo' || CHR(13) || CHR(10) ||
'2: chặn' || CHR(13) || CHR(10) ||
'khác 1, 2: không xử lý', '01233',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.TreatmentFinish.IsCheckValueMaxlengthOption');
COMMIT;