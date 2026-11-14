INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.TreatmentFinish.IsAllowTreatmentFinishDepartmentIsActiveFee', '', 
'Có cho phép kết thúc điều trị khi khoa chưa khóa chi phí không'|| CHR(13) || CHR(10) ||
'1- Không' || CHR(13) || CHR(10) ||
'Khác 1: có', '01095',  'HIS.Desktop.Plugins.TreatmentFinish'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.TreatmentFinish.IsAllowTreatmentFinishDepartmentIsActiveFee');