INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.TreatmentFinish.TreatmentEndTypeIsTransfer', '', 
'Chặn không cho bệnh nhân khám chuyển viện khi có y lệnh đơn phòng khám hay không? ' 
|| CHR(13) || CHR(10) || ' - 1: Chặn'
|| CHR(13) || CHR(10) || ' - 2: Cảnh báo' 
|| CHR(13) || CHR(10) || ' - Khác 1,2 không chặn, ko cảnh báo', '01108',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.TreatmentFinish.TreatmentEndTypeIsTransfer');


