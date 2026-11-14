INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.CALL_PATIENT.IS_DOB_YEAR','0','Có đọc thông tin năm sinh hay không
1: có.khác 1 : không');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('MOS.HIS_TREATMENT.END_CODE_OPTION','1','Các tùy chọn sinh số ra viện.1: Số ra viện có dạng XXXXXX/YY, trong đó X là số tự tăng, Y là 2 số cuối của năm. 2: Số ra viện có dạng TT/XXXXXX/YY, trong đó, T là mã diện điều trị X là số tự tăng, Y là 2 số cuối của năm');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.CALL_PATIENT.DOB_YEAR','Sinh năm','Đọc tên: Sinh năm');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('MOS.HIS_SERVICE_REQ.IS_ALLOWING_PROCESSING_SUBCLINICAL_AFTER_LOCKING_TREATMENT','0','Cho phép xử lý chỉ định CLS sau khi khóa hồ sơ điều trị hay không. 1: Cho phép. Khác 1: Không cho phép');
update his_config set description = 'Key cấu hình chọn kiểu xử lý load ảnh.1: Sử dụng kết nối PACS nội bộ.2: Sử dụng kết nối PACS của Sency
khác: sử dụng kết nối camera'
where key = 'HIS.Desktop.Plugins.ServiceExecute.OptionImage';