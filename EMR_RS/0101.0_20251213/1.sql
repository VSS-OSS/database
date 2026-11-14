INSERT INTO EMR_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,VALUE, MODULE_LINKS)
SELECT 'EMR.2ID.STORAGE_INFO', '',
'Cấu hình hệ thống khai báo thông tin kết nối kho lưu trữ 2ID'|| CHR(13) || CHR(10) ||
'Giá trị cấu hình có dạng <URL>|<keyAuth>|<secretKey>. trong đó' || CHR(13) || CHR(10) ||
'<URL>: địa chỉ đến server lưu trữ' || CHR(13) || CHR(10) ||
'<keyAuth> và <secretKey>: thông tin bảo mật do 2ID cung cấp', '',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM EMR_CONFIG WHERE KEY = 'EMR.2ID.STORAGE_INFO');
COMMIT;
