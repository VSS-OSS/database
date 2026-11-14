INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.QD_130_BYT.XML3.MA_BENH_OPTION', '', 
'Cấu hình bổ sung mã bệnh chính của hồ sơ vào mã bệnh trong XML 3'|| CHR(13) || CHR(10) ||
'1: Chỉ bổ sung mã bệnh chính vào trường MA_BENH' || CHR(13) || CHR(10) ||
'2: Chỉ bổ sung mã bệnh chính YHCT vào trường MA_BENH_YHCT' || CHR(13) || CHR(10) ||
'3: Bổ sung cả mã bệnh và mã bệnh YHCT'
, '01154',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.QD_130_BYT.XML3.MA_BENH_OPTION');

COMMIT;