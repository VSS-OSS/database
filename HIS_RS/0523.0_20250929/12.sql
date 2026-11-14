INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.HisIcd.AutoMapIcd10WithIcdYhct', '', 
'Tự động ánh xạ mã icd10 theo mã icd YHCT'|| CHR(13) || CHR(10) ||
'- 1: Có' || CHR(13) || CHR(10) ||
'- khác 1: không', '01194',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.HisIcd.AutoMapIcd10WithIcdYhct');
COMMIT;