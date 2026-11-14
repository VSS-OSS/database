WHENEVER SQLERROR EXIT FAILURE

-- bổ sung + update key cấu hình hệ thống:
UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình số lượng cảnh báo thuốc còn trong thầu khi nhập thuốc vật tư' WHERE KEY = 'HIS.DESKTOP.IMP_MEST_CREATE.BID_MEDI_MATE.ALERT_AMOUNT';
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.Desktop.Plugins.ImpMestCreate__DefaultImpVAT','','Cấu hình tỷ lệ VAT mặc định khi nhập thuốc/vật tư');
---
insert into his_report_type_cat (category_code,category_name,report_type_code) values ('KHAM1','TQTC,TM,TH,TK,CXK,UNG','MRS00667');
insert into his_report_type_cat (category_code,category_name,report_type_code) values ('KHAM2','TQCT1 có TMH','MRS00667');
insert into his_report_type_cat (category_code,category_name,report_type_code) values ('KHAM3','TQTC2','MRS00667');
insert into his_report_type_cat (category_code,category_name,report_type_code) values ('KHAM4','TQĐB','MRS00667');
insert into his_report_type_cat (category_code,category_name,report_type_code) values ('KHAM5','Khám CK Thứ 2','MRS00667');
insert into his_report_type_cat (category_code,category_name,report_type_code) values ('KHAM6','TMH','MRS00667');
insert into his_report_type_cat (category_code,category_name,report_type_code) values ('KHAM7','TÁI KHÁM','MRS00667');