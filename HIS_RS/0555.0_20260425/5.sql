INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.XML3220.CT03.USE_SUBS_SIGNER', '0',
'1: Lấy thông tin người ký thay thay cho thông tin của trưởng khoa, giám đốc(thủ trưởng đơn vị)' || CHR(13) || CHR(10) ||
'Khác 1: Lấy thông tin của trưởng khoa, giám đốc(thủ trưởng đơn vị) ', '01282',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.XML3220.CT03.USE_SUBS_SIGNER');
COMMIT;