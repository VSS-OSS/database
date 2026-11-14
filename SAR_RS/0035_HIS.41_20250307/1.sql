 --them mau chi tiet MRS00166
insert into sar_report_template(report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL) select (select id from sar_report_type where report_type_code = 'MRS00166'),'MRS0016602','Danh sách bệnh nhân chỉ định DVKT theo loại','{"FILE_NAME":"MRS00662_BaoCaoTongHopBienLaiThuTien.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\MRS00662_BaoCaoTongHopBienLaiThuTien.xlsx","EXTENSION":""}' from dual where not exists (select 1 from sar_report_template where report_template_code = 'MRS00166');
commit;


update sar_rety_fofi set form_field_id = (select id from sar_form_field where form_field_code = 'FTHIS000032'), JSON_OUTPUT = '"SERVICE_TYPE_ID":{0},"SERVICE_ID":{1}' where id = (select id from sar_rety_fofi where report_type_id = (select id from sar_report_type where report_type_code = 'MRS00166') and JSON_OUTPUT = '"SERVICE_TYPE_ID":{0}');
commit;

 --them mau chi tiet MRS00924
insert into sar_report_template(report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL) select (select id from sar_report_type where report_type_code = 'MRS00924'),'MRS0092401','Bảng kê thanh toán viện phí','{"FILE_NAME":"MRS00662_BaoCaoTongHopBienLaiThuTien.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\MRS00662_BaoCaoTongHopBienLaiThuTien.xlsx","EXTENSION":""}' from dual where not exists (select 1 from sar_report_template where report_template_code = 'MRS00924');
commit;

 --them mau chi tiet TKB0000018
insert into sar_report_template(report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL) select (select id from sar_report_type where report_type_code = 'TKB0000018'),
'TKB000001802','Báo cáo thống kê bệnh nhân chỉ định dịch vụ xét nghiệm',
'{"FILE_NAME":"MRS00662_BaoCaoTongHopBienLaiThuTien.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\MRS00662_BaoCaoTongHopBienLaiThuTien.xlsx","EXTENSION":""}' 
from dual where not exists (select 1 from sar_report_template where report_template_code = 'TKB000001802');
commit;

--them dieu kien loc MRS00652
insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,IS_ACTIVE)  select (select id from sar_report_type where report_type_code = 'MRS00652'),(select id from sar_form_field where form_field_code = 'FTHIS000014'),(select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00652')),';Lấy theo chi nhánh đang chọn;Tổng hợp theo Trạm;Tổng hợp theo Trạm và Trung tâm','"BRANCH_TYPE":{0}','0','1' from dual where not exists(select 1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00652') and json_output like '"BRANCH_TYPE":{0}%');
commit;

--them dieu kien loc MRS00243
insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,IS_ACTIVE)  select (select id from sar_report_type where report_type_code = 'MRS00243'),(select id from sar_form_field where form_field_code = 'FTHIS000014'),(select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00243')),';Lấy theo chi nhánh đang chọn;Tổng hợp theo Trạm;Tổng hợp theo Trạm và Trung tâm','"BRANCH_TYPE":{0}','0','1' from dual where not exists(select 1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00243') and json_output like '"BRANCH_TYPE":{0}%');
commit;

--them dieu kien loc MRS00318
insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,IS_ACTIVE)  select (select id from sar_report_type where report_type_code = 'MRS00318'),(select id from sar_form_field where form_field_code = 'FTHIS000014'),(select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00318')),';Lấy theo chi nhánh đang chọn;Tổng hợp theo Trạm;Tổng hợp theo Trạm và Trung tâm','"BRANCH_TYPE":{0}','0','1' from dual where not exists(select 1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00318') and json_output like '"BRANCH_TYPE":{0}%');
commit;

--them dieu kien loc MRS00017
insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,IS_ACTIVE)  select (select id from sar_report_type where report_type_code = 'MRS00017'),(select id from sar_form_field where form_field_code = 'FTHIS000014'),(select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00017')),';Lấy theo chi nhánh đang chọn;Tổng hợp theo Trạm;Tổng hợp theo Trạm và Trung tâm','"BRANCH_TYPE":{0}','0','1' from dual where not exists(select 1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00017') and json_output like '"BRANCH_TYPE":{0}%');
commit;

--them dieu kien loc MRS00018
insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,IS_ACTIVE)  select (select id from sar_report_type where report_type_code = 'MRS00018'),(select id from sar_form_field where form_field_code = 'FTHIS000014'),(select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00018')),';Lấy theo chi nhánh đang chọn;Tổng hợp theo Trạm;Tổng hợp theo Trạm và Trung tâm','"BRANCH_TYPE":{0}','0','1' from dual where not exists(select 1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00018') and json_output like '"BRANCH_TYPE":{0}%');
commit;

--them dieu kien loc MRS00019
insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,IS_ACTIVE)  select (select id from sar_report_type where report_type_code = 'MRS00019'),(select id from sar_form_field where form_field_code = 'FTHIS000014'),(select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00019')),';Lấy theo chi nhánh đang chọn;Tổng hợp theo Trạm;Tổng hợp theo Trạm và Trung tâm','"BRANCH_TYPE":{0}','0','1' from dual where not exists(select 1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00019') and json_output like '"BRANCH_TYPE":{0}%');
commit;