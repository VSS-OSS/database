--Bổ sung control release thiếu của bản trước
--Không cần phân quyền, chỉ có admin mới đc sử dụng
REM INSERTING into ACS_RS.ACS_CONTROL
SET DEFINE OFF;
Insert into ACS_RS.ACS_CONTROL (CONTROL_CODE,CONTROL_NAME) values ('HIS000009','Tải lại cấu hình LIS');
Insert into ACS_RS.ACS_CONTROL (CONTROL_CODE,CONTROL_NAME) values ('HIS000008','Xuất excel form xem in');
