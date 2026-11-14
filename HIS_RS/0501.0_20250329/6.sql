INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.TreatmentFinish.EndDepartmentSubsHeadOption', '', 
'Cấu hình hiển thị mặc định người ký thay trưởng khoa'|| CHR(13) || CHR(10) ||
'- Giá trị 1: Tài khoản đăng nhập' || CHR(13) || CHR(10) ||
'- Khác 1: Không hiển thị', '01157',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.TreatmentFinish.EndDepartmentSubsHeadOption');
COMMIT;