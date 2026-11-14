INSERT INTO HIS_CONFIG (KEY,DESCRIPTION,CONFIG_CODE,MODULE_LINKS ) SELECT 
'MOS.HIS_PATIENT_TYPE_ALTER.NOT_AUTO_CHECK_5_YEAR_6_MONTH',
'Cấu hình không tự động check 5 năm 6 tháng'  || CHR(13) || CHR(10) || 
'- 1: Không tự động check' || CHR(13) || CHR(10) ||
'- Khác 1: Tự động check theo thời gian',
'01024',
'HIS.Desktop.Plugins.RegisterV2,HIS.Desktop.Plugins.CallPatientTypeAlter'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_PATIENT_TYPE_ALTER.NOT_AUTO_CHECK_5_YEAR_6_MONTH');