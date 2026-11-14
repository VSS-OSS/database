WHENEVER SQLERROR EXIT FAILURE

UPDATE HIS_CONFIG SET DESCRIPTION = 'Khai báo các module_link ngăn cách bởi dấu phẩy, tương ứng với các màn hình cho phép áp dụng sử dụng bộ Fonts chữ đặc biệt (font chữ Tây Nguyên)' WHERE KEY = 'HIS.Desktop.ApplySpecialFont.ModuleLinks';

COMMIT;