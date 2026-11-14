INSERT INTO HIS_CONFIG (KEY,DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.AssignPrescription.AllowOverMaxExpendService',
'Cấu hình cho phép kê thuốc vật tư hao phí đi kèm vượt giới hạn số tiền hao phí của dịch vụ:'|| CHR(13) || CHR(10) ||
'1: Cảnh báo' || CHR(13) || CHR(10) ||
'2: Cho phép' || CHR(13) || CHR(10) ||
'Khác 1,2:- Chặn', '01251', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescription.AllowOverMaxExpendService');
COMMIT;