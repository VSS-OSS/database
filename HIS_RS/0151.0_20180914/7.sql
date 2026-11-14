-- Nhóm báo cáo MRS00600
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00600','Điện tim','DT' from dual where not exists( select 1 from his_report_type_cat where report_type_code='MRS00600' and category_code='DT');
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00600','Sao giấy tờ','SGT' from dual where not exists( select 1 from his_report_type_cat where report_type_code='MRS00600' and category_code='SGT');
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00600','Khám sức khỏe','KSK' from dual where not exists( select 1 from his_report_type_cat where report_type_code='MRS00600' and category_code='KSK');

-- Nhóm báo cáo MRS00601
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00601','Điện tim','DT' from dual where not exists( select 1 from his_report_type_cat where report_type_code='MRS00601' and category_code='DT');
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00601','Điện não','DN' from dual where not exists( select 1 from his_report_type_cat where report_type_code='MRS00601' and category_code='DN');
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00601','XQ Cận chóp','CC' from dual where not exists( select 1 from his_report_type_cat where report_type_code='MRS00601' and category_code='CC');
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00601','X Quang','XQ' from dual where not exists( select 1 from his_report_type_cat where report_type_code='MRS00601' and category_code='XQ');
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00601','Chụp CT','CT' from dual where not exists( select 1 from his_report_type_cat where report_type_code='MRS00601' and category_code='CT');
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00601','Tiêm','TI' from dual where not exists( select 1 from his_report_type_cat where report_type_code='MRS00601' and category_code='TI');