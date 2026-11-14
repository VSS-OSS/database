INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.AssignPrescriptionPK.TuberculosisOption', '', 
'Cấu hình quản lý kê thuốc lao cho hồ sơ ' 
|| CHR(13) || CHR(10) || ' - Giá trị 1: Chặn khi chưa có số quản lý'
|| CHR(13) || CHR(10) || ' - Khác 1: không chặn', '01110',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescriptionPK.TuberculosisOption');