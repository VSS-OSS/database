INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.RegisterV2.IsAllowProgramPatientOld', '', 
'Cho phép lấy lại thông tin chương trình khi tiếp đón bệnh nhân cũ hay không'|| CHR(13) || CHR(10) ||
'1- không cho phép' || CHR(13) || CHR(10) ||
'Khác 1- cho phép', '01159',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.RegisterV2.IsAllowProgramPatientOld');
commit;