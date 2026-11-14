--thiet lap moi truong ve uft-8
update his_service_type set service_type_name = 'Phục hồi chức năng' where id = 13;
update his_service_req_type set service_req_type_name = 'Phục hồi chức năng' where id = 12;

update HIS_EXECUTE_ROLE set EXECUTE_ROLE_NAME = 'Thực hiện' where id = 1;
update HIS_EXECUTE_ROLE set EXECUTE_ROLE_NAME = 'Gây mê phẫu thuật thủ thuật' where id = 2;
update HIS_EXECUTE_ROLE set EXECUTE_ROLE_NAME = 'Phụ mổ phẫu thuật thủ thuật' where id = 3;
update HIS_EXECUTE_ROLE set EXECUTE_ROLE_NAME = 'Phụ mê phẫu thuật thủ thuật' where id = 4;
update HIS_EXECUTE_ROLE set EXECUTE_ROLE_NAME = 'Dụng cụ viên phẫu thuật thủ thuật' where id = 5;
update HIS_EXECUTE_ROLE set EXECUTE_ROLE_NAME = 'Y tá điều dưỡng' where id = 6;

drop trigger "HIS_RS"."HIS_TREATMENT_5";