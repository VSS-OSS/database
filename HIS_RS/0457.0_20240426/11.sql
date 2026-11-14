INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.BedHistory.IsShareBedFeeOffAllPatients', '', 
'Có tính tiền giường nằm ghép cho tất cả bệnh nhân không' 
|| CHR(13) || CHR(10) || ' 1 - Có', '01105',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.BedHistory.IsShareBedFeeOffAllPatients');