update his_config set DEFAULT_VALUE ='1' where key = 'LIS.LIS_SAMPLE.CREATE_BARCODE_BY_TREATMENT_CODE';

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.Desktop.Plugins.AssignService.ServiceHasPaymentLimitBHYT','','Dịch vụ có giới hạn thanh toán BHYT, các mã dịch vụ cách nhau bởi dấu phẩy.'); --nếu lỗi do đã tồn tại key thì không sao (do đã chạy ở bản 159.1)


-- thêm nhóm báo cáo cho mrs 630
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00630','Nước tiểu','NT' from dual
where not exists( select 1 from his_report_type_cat where report_type_code='MRS00630' and category_code='NT');
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00630','Nội soi tiêu hóa','NSTH' from dual where not exists( select 1 from his_report_type_cat where report_type_code='MRS00630' and category_code='NSTH');
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00630','Điện tim','DT' from dual where not exists( select 1 from his_report_type_cat where report_type_code='MRS00630' and category_code='DT');
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00630','Siêu âm','SA' from dual where not exists( select 1 from his_report_type_cat where report_type_code='MRS00630' and category_code='SA');
-- thêm nhóm báo cáo cho mrs 627
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00627','Khám nội','KHAMNOI' from dual
where not exists( select 1 from his_report_type_cat where report_type_code='MRS00627' and category_code='KHAMNOI');
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00627','Phẫu thuật Mổ Ruột thừa','PTMORT' from dual
where not exists( select 1 from his_report_type_cat where report_type_code='MRS00627' and category_code='PTMORT');