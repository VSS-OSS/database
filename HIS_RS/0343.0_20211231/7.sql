INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) 
SELECT 'MOS.HR.ADDRESS', '', 
'Cấu hình kết nối phần mềm Quản Lý Nhân Sự của bệnh viện.'|| CHR(13) || CHR(10) ||
'Ví dụ: {"Address":"http://14.232.245.27:1340","Loginname":"test","Password":"X#^v@1@7@C*","GrantType":"password","ClientId":"8zcc96owddujaxavbbf0rtov2qg951tu","ClientSecret":"poaypucebljkwjet5aehitnazi0tkh6d"}'
, null 
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HR.ADDRESS');

COMMIT;