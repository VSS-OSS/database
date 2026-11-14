INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.HIS_SEVERE_ILLNESS_INFO.SYNC_INFO', '', 
'Khai báo thông số đồng bộ ca tử vong. Cấu hình khai báo theo dạng'|| CHR(13) || CHR(10) ||
'<userName>;<password>;<url>;<maCskcb> trong đó:' || CHR(13) || CHR(10) ||
'<userName> là tên đăng nhập được cấp' || CHR(13) || CHR(10) ||
'<password> là mật khẩu đăng nhập' || CHR(13) || CHR(10) ||
'<url> là api đồng bộ ca tử vong' || CHR(13) || CHR(10) ||
'<maCskb> là mã cơ sở khám chữa bệnh', '01158',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SEVERE_ILLNESS_INFO.SYNC_INFO');
COMMIT;