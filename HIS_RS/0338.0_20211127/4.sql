INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('LIS.Desktop.Plugins.LisSampleList.ConnectionInfo', null, 
'Khai báo thông tin kết nối hệ thống kết quả sét nghiệm.' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'Cấu hình có dạng <Địa chỉ>|<Tài khoản>|<Mật khẩu>|<public key>' || CHR(13) || CHR(10) ||
'Ví dụ: https://ketquaxetnghiem.ytethongminh.vn|bvhn|12345678@|MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQCzS9r85kB3f'
, 'LIS.Desktop.Plugins.LisSampleList');

COMMIT;