INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.RefundByTransfer.MBBInfo', '', 
'Thông tin kết nối hoàn viện phí qua ngân hàng MB bank'|| CHR(13) || CHR(10) ||
'Cấu hình có dạng <Source Acc>|<Clientid>|<redirect uri>|<auth url>|<token url>' || CHR(13) || CHR(10) ||
'- <Source Acc>: Thông tin tài khoản nguồn' || CHR(13) || CHR(10) ||
'- <Clientid>: Thông tin clientId do ngân hàng cấp' || CHR(13) || CHR(10) ||
'- <redirect uri>: Thông tin link callback sau khi đăng nhập. Cần đăng ký với ngân hàng' || CHR(13) || CHR(10) ||
'- <auth url>: Thông tin api đầy đủ phục vụ show giao diện đăng nhập ngân hàng' || CHR(13) || CHR(10) ||
'- <token url>: Thông tin api đầy đủ phục vụ lấy token sau khi đăng nhập' ,
'01274',
''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.RefundByTransfer.MBBInfo');
COMMIT;