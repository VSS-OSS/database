INSERT INTO HIS_CONFIG (KEY,DESCRIPTION,CONFIG_CODE,MODULE_LINKS ) SELECT 
'MOS.HIS_KSK_DRIVER.CONNECTION_INFO',
'Cấu hình khai báo thông tin kết nối đồng bộ dữ liệu khám sức khỏe lái xe.' || CHR(13) || CHR(10) ||
'Cấu hình khai báo theo dạng <mã cơ sở>;<user>;<pass>;<url>;<chứng thư>;<pass chứng thư>' || CHR(13) || CHR(10) ||
'Nếu có nhiều cơ sở thì môi cơ sở khai báo 1 bộ thông tin phân cách nhau bởi dấu gạch đứng(|) trong đó'  || CHR(13) || CHR(10) || 
'- <mã cơ sở>: Mã của cơ sở khám chữ bệnh trên hệ thống HIS' || CHR(13) || CHR(10) ||
'- <user>: Tài khoản đăng nhập hệ thống KSK cấp cho cơ sở'|| CHR(13) || CHR(10) ||
'- <pass>: Mật khẩu tương ứng đã được mã hóa MD5'|| CHR(13) || CHR(10) ||
'- <url>: Api tích hợp giấy khám sức khỏe.'|| CHR(13) || CHR(10) ||
'- <chứng thư>: Đường dẫn đến file chứng thư số phục vụ ký dữ liệu đặt tại backend MOS. Không có giá trị sẽ không thực hiện ký.'|| CHR(13) || CHR(10) ||
'- <pass chứng thư>: Mật khẩu mở chứng thư',
'01030',
'HIS.Desktop.Plugins.HisKskDriverList'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_KSK_DRIVER.CONNECTION_INFO');

COMMIT;