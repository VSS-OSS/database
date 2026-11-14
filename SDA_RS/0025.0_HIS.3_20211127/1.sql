UPDATE SDA_CONFIG_APP SET DESCRIPTION = 'Giá trị có dạng AA:2 với AA là mã đối tượng điều trị, 2 là số bản in. Có thể có nhiều cặp giá trị khác nhau được phân cách bởi dấu phẩy (,)' 
WHERE KEY = 'CONFIG_KEY__HIS_DESKTOP_PRINT_NOW__NUM_COPY';

COMMIT;