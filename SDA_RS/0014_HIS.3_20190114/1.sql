INSERT INTO SDA_CONFIG_APP (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('CONFIG_KEY__HIS_IS_USE_REDIS_CACHE_SERVER','0','Có sử dụng chế độ gọi api sử dụng Redis cache server hay không, giá trị = 1: gọi api sử dụng Redis cache server, giá trị khác: gọi api tải dữ liệu theo cách thông thường');
UPDATE SDA_CONFIG_APP set DESCRIPTION = 'Cấu hình chế độ bặt tắt lưu dữ liệu cache về máy trạm. Đặt 1 là bật với chế độ cache sqlite, 2 là bật với chế độ cache redis, giá trị khác là tắt.', DEFAULT_VALUE = 1 where key = 'CONFIG_KEY__HIS_DESKTOP_IS_USE_CACHE_LOCAL';

