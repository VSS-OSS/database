INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.AssignPrescription.AllowKidneyPresOutPatient', '', 
'Cấu hình kê đơn chạy thận cho bệnh nhân từ phòng khám'|| CHR(13) || CHR(10) ||
'- 1: Cho phép' || CHR(13) || CHR(10) ||
'- Khác 1: Không cho phép', '01187',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescription.AllowKidneyPresOutPatient');
commit;