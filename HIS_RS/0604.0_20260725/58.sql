INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_KSK_SYNC.HSSK_HOC_2062_CONNECTION_INFO', '',
'Cấu hình hệ thống khai báo thông tin liên thông Khám sức khỏe (QĐ 2062) lên HOC.'|| CHR(13) || CHR(10) ||
'Giá trị khai báo có dạng' || CHR(13) || CHR(10) ||
'MaCsyt|Username|Password|ClientId|MaTinh|GrantType|TokenUrl|PushUrl|PrivateKey', '01338',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_KSK_SYNC.HSSK_HOC_2062_CONNECTION_INFO');
COMMIT;