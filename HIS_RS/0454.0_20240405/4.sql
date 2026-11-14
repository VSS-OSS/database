INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.RegisterV2.EditOldPatientInformationOption', '', 
'Có cho phép sửa thông tin bệnh nhân khi tiếp đón bằng mã BN, Mã ĐT, Mã HK, SDT không', '01101',  'HIS.Desktop.Plugins.RegisterV2'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.RegisterV2.EditOldPatientInformationOption');