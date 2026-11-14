INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.HIS_BABY.CONNECTION_INFO', '', 
'Khai báo thông tin kết nối đồng bộ dữ liệu chứng sinh. Cấu hình khai báo theo dạng <mã cơ sở>;<user>;<pass>;<url>;<chứng thư>;<pass chứng thư>. Nếu có nhiều cơ sở thì môi cơ sở khai báo 1 bộ thông tin phân cách nhau bởi dấu gạch đứng(|) trong đó'|| CHR(13) || CHR(10) ||
'- <mã cơ sở>: Mã của cơ sở khám chữa bệnh trên hệ thống HIS.' || CHR(13) || CHR(10) ||
'- <url>: Api tích hợp giấy chứng sinh.' || CHR(13) || CHR(10) ||
'- <chứng thư>: Đường dẫn đến file chứng thư số phục vụ ký dữ liệu đặt tại backend MOS. Không có giá trị sẽ không thực hiện ký.' || CHR(13) || CHR(10) ||
'- <pass chứng thư>: Mật khẩu mở chứng thư.', '01041',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_BABY.CONNECTION_INFO');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.HIS_DEATH.CONNECTION_INFO', '', 
'Khai báo thông tin kết nối đồng bộ dữ liệu chứng tử. Cấu hình khai báo theo dạng <mã cơ sở>;<user>;<pass>;<url>;<chứng thư>;<pass chứng thư>. Nếu có nhiều cơ sở thì môi cơ sở khai báo 1 bộ thông tin phân cách nhau bởi dấu gạch đứng(|) trong đó'|| CHR(13) || CHR(10) ||
'- <mã cơ sở>: Mã của cơ sở khám chữa bệnh trên hệ thống HIS.' || CHR(13) || CHR(10) ||
'- <url>: Api tích hợp giấy chứng tử.' || CHR(13) || CHR(10) ||
'- <chứng thư>: Đường dẫn đến file chứng thư số phục vụ ký dữ liệu đặt tại backend MOS. Không có giá trị sẽ không thực hiện ký.' || CHR(13) || CHR(10) ||
'- <pass chứng thư>: Mật khẩu mở chứng thư.', '01041',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_DEATH.CONNECTION_INFO');