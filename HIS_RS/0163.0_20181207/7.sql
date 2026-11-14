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
-- thêm nhóm báo cáo cho mrs 335
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00335','Nội soi tai','335NST' from dual
where not exists( select 1 from his_report_type_cat where report_type_code='MRS00335' and category_code='335NST');
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00335','Nội soi mũi','335NSM' from dual
where not exists( select 1 from his_report_type_cat where report_type_code='MRS00335' and category_code='335NSM');
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00335','Nội soi họng','335NSH' from dual
where not exists( select 1 from his_report_type_cat where report_type_code='MRS00335' and category_code='335NSH');
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00335','Nội soi cổ tử cung','335CTC' from dual
where not exists( select 1 from his_report_type_cat where report_type_code='MRS00335' and category_code='335CTC');

--them nhóm báo cáo mrs00633
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00633','Các dịch vụ ICU','ICU' from dual
where not exists( select 1 from his_report_type_cat where report_type_code='MRS00633' and category_code='ICU');


update his_config set description = 'Cho phép thu hồi đơn phòng khám ở danh sách xuất
1 - có
0 - không' where key = 'HIS_EXP_MEST.EXP_MEST_TYPE.EXAM_PRES.IS_ALLOW_MOBA';