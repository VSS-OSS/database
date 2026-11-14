INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.PACS.CARESTREAM_CONNECT_INFO', '',
'Cấu hình thông tin kết nối PACS CARESTREAM. Khai báo dạng JSON.' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'ApiBaseUrl: Gốc URL của API RIS' || CHR(13) || CHR(10) ||
'UserName: Tài khoản gọi API RIS (do PACS cấp).' || CHR(13) || CHR(10) ||
'Password: Mật khẩu tài khoản API RIS.' || CHR(13) || CHR(10) ||
'ViewerBaseUrl: Gốc URL người dùng HIS truy cập được để xem ảnh. Bỏ trống thì lấy theo ApiBaseUrl.' || CHR(13) || CHR(10) ||
'ViewerUserName: Tài khoản trình xem ảnh Vue Motion.' || CHR(13) || CHR(10) ||
'ViewerPassword: Mật khẩu trình xem ảnh Vue Motion.' || CHR(13) || CHR(10) ||
'--- VÍ DỤ ---' || CHR(13) || CHR(10) ||
'{"ApiBaseUrl":"https://carestream.bvnd115.com","UserName":"his","Password":"***","ViewerBaseUrl":"https://carestream.bvnd115.com","ViewerUserName":"pacsview","ViewerPassword":"***"}',
'01374',
''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.PACS.CARESTREAM_CONNECT_INFO');