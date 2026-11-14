INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.HIS_SERVICE_REQ.AUTO_ADD_EXCUTE_ROLE.SERVICE_REQ_TYPE_CODE', '', 
'Khai báo mã loại y lệnh tự động thêm thành viên vào kíp thực hiện khi bắt đầu y lệnh và xử lý dịch vụ. Chỉ áp dụng với các dịch vụ được thiết lập xử lý tại chức năng “Xử lý dịch vụ”. Khai báo các mã loại y lệnh ngăn cách nhau bởi dấu phẩy',
'01062',  'HIS.Desktop.Plugins.ExecuteRoom, HIS.Desktop.Plugins.ServiceExecute'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERVICE_REQ.AUTO_ADD_EXCUTE_ROLE.SERVICE_REQ_TYPE_CODE');


ALTER TABLE HIS_EXECUTE_ROLE 
ADD (IS_SUBCLINICAL NUMBER(2) );

ALTER TABLE HIS_EXECUTE_ROLE 
ADD (IS_SUBCLINICAL_RESULT NUMBER(2) );

COMMENT ON COLUMN HIS_EXECUTE_ROLE.IS_SUBCLINICAL IS '1 - La ky thuat vien';

COMMENT ON COLUMN HIS_EXECUTE_ROLE.IS_SUBCLINICAL_RESULT IS '1 - La nguoi doc ket qua';
