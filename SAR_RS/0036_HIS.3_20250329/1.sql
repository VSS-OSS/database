 -- them dieu kien loc Khoa chi dinh MRS00080
insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,IS_ACTIVE)  select (select id from sar_report_type where report_type_code = 'MRS00080'),(select id from sar_form_field where form_field_code = 'FTHIS000016'),(select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00080')),'Khoa chỉ định:','"REQUEST_DEPARTMENT_IDs":{0}','0','1' from dual where not exists(select 1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00080') and json_output like '"REQUEST_DEPARTMENT_IDs":{0}%');
commit;

 -- them dieu kien loc nguoi chi dinh MRS00080
insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,IS_ACTIVE)  select (select id from sar_report_type where report_type_code = 'MRS00080'),(select id from sar_form_field where form_field_code = 'FTHIS000016'),(select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00080')),'Người chỉ định:','"REQUEST_LOGINNAMEs":{0}','0','1' from dual where not exists(select 1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00080') and json_output like '"REQUEST_LOGINNAMEs":{0}%');
commit;

 -- them dieu kien loc Khoa thuc hien MRS00080
insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,IS_ACTIVE)  select (select id from sar_report_type where report_type_code = 'MRS00080'),(select id from sar_form_field where form_field_code = 'FTHIS000016'),(select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00080')),'Khoa thực hiện:','"EXECUTE_DEPARTMENT_IDs":{0}','0','1' from dual where not exists(select 1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00080') and json_output like '"EXECUTE_DEPARTMENT_IDs":{0}%');
commit;


 --them mau chi tiet MRS0008002
insert into sar_report_template(report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL) select (select id from sar_report_type where report_type_code = 'MRS00080'),'MRS0008002','MRS0008002_Báo cáo tài chính C79bC80b theo khoa  chỉ định_thực hiện','{"FILE_NAME":"MRS0008002_BaoCaoTaiChinhC79b80bTheoKhoa.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\MRS0008002_BaoCaoTaiChinhC79b80bTheoKhoa.xlsx","EXTENSION":""}' from dual where not exists (select 1 from sar_report_template where report_template_code = 'MRS0008002');
commit;

 --them mau chi tiet MRS0008003
insert into sar_report_template(report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL) select (select id from sar_report_type where report_type_code = 'MRS00080'),'MRS0008003','MRS0008003_Báo cáo tài chính C79bC80b theo tháng','{"FILE_NAME":"MRS0008003_BaoCaoTaiChinhC79b80bTheoThang.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\MRS0008003_BaoCaoTaiChinhC79b80bTheoKhoa.xlsx","EXTENSION":""}' from dual where not exists (select 1 from sar_report_template where report_template_code = 'MRS0008003');
commit;