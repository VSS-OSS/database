INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.EnterKskInfomantionVer2.CheckReq', '', 
'kiểm tra y lệnh khi kết thúc hồ sơ ksk nếu có y lệnh'|| CHR(13) || CHR(10) ||
'- 1: kiểm tra dịch vụ chưa hoàn thành khi kết thúc ksk' || CHR(13) || CHR(10) ||
'- Khác 1: bỏ qua', '01431',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.EnterKskInfomantionVer2.CheckReq');
COMMIT;