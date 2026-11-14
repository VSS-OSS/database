INSERT INTO SDA_CONFIG_APP (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('CONFIG_KEY_HIS_DESKTOP_ASSIGN_SERVICE_PRINT_NOW','0','Có xem trước khi in khi nhấn lưu in ở màn hình chỉ định dịch vụ hay không, giá trị = 1: xem trước khi in, giá trị = 0: in ngay');
UPDATE SDA_CONFIG_APP set description = 'Mặc định check ô khám thu sau theo giá trị đối tượng được cấu hình', DEFAULT_VALUE = '',VALUE_TYPE = 'string' where key = 'CONFIG_KEY__DEFAULT_CONFIG_IS_NOT_REQUIRE_FEE';

