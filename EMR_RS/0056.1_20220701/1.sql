UPDATE EMR_CONFIG SET 
DESCRIPTION = 'Cấu hình sử dụng thư viện in văn bản. '|| CHR(13) || CHR(10) || 'Giá trị 0: in thư viện của Dev.' || CHR(13) || CHR(10) || 'Giá trị 1: in thư viện của Apose pdf.' || CHR(13) || CHR(10) || 'Giá trị 2: in gọi vào service exe chạy độc lập HIS.' || CHR(13) || CHR(10) || 'Giá trị mặc định bằng 2', DEFAULT_VALUE = '2',VALUE = ''
WHERE KEY = 'EMR.EMR_SIGN.PRINT_LIBIARY_OPTION';

COMMIT;
