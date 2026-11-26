INSERT INTO SDA_CONFIG_APP (KEY, DEFAULT_VALUE, VALUE_TYPE, DESCRIPTION, APP_CODE, MODULE_LINKS)
SELECT 'CONFIG_KEY__HIS_DESKTOP__CACHE_LOCAL_SYNC_ALL_ON_START', '0', 'int', 'Đồng bộ toàn bộ cache cục bộ (danh mục lưu trên máy trạm) một lần ngay khi vào màn hình chính, chạy nền không chặn người dùng. Chỉ có tác dụng khi CONFIG_KEY__HIS_DESKTOP_IS_USE_CACHE_LOCAL bật. 1: Bật - mỗi lần mở phần mềm máy trạm tự lấy danh mục mới, không phải xóa cache thủ công. Khác 1 (mặc định 0): Như cũ - chỉ đồng bộ theo chu kỳ', 'HIS', ''
  FROM DUAL
 WHERE NOT EXISTS (SELECT 1 FROM SDA_CONFIG_APP WHERE KEY = 'CONFIG_KEY__HIS_DESKTOP__CACHE_LOCAL_SYNC_ALL_ON_START');

COMMIT;
