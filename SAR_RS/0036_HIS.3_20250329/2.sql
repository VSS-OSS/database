 --them mau chi tiet MRS00282
insert into sar_report_template(report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL) select (select id from sar_report_type where report_type_code = 'MRS00282'),'MRS0028203','Biên bản kiểm nhập thuốc/vật (trả lại)','{"FILE_NAME":"MRS0028203_BBKN.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\MRS0028203_BBKN.xlsx","EXTENSION":""}' from dual where not exists (select 1 from sar_report_template where report_template_code = 'MRS0028203');
commit;
 
-- them dieu kien loc MRS00555
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00555' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000019'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00555') ), 'Lấy thêm dịch vụ được chỉ định', ''||chr(34)||'IS_GET_SERVICE_ASSIGN'||chr(34)||':{0}', null FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00555') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000019') AND JSON_OUTPUT like '%'||chr(34)||'IS_GET_SERVICE_ASSIGN'||chr(34)||':{0}%'));
commit;

 --them mau chi tiet MRS00555
insert into sar_report_template(report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL) select (select id from sar_report_type where report_type_code = 'MRS00555'),'MRS0055504','Thông kê đăng ký, khám chữa bệnh','{"FILE_NAME":"MRS0055504_BBKN.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\MRS0055504_BBKN.xlsx","EXTENSION":""}' from dual where not exists (select 1 from sar_report_template where report_template_code = 'MRS0055504');
commit;
--them bieu bao cao
insert into SAR_REPORT_TYPE(REPORT_TYPE_CODE,REPORT_TYPE_NAME,DESCRIPTION) values('TKB0000036','Tổng hợp số lượng bệnh nhân đến khám bệnh','');

--them mau chi tiet TKB0000036
insert into sar_report_template(report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL) select (select id from sar_report_type where report_type_code = 'TKB0000036'),'TKB0000036','Tổng hợp số lượng bệnh nhân đến khám bệnh','{"FILE_NAME":"TKB0000026_Báo cáo chi tiết viện phí nội trú theo từng bệnh nhân.xlsx","URL":"\\Upload\\SAR\\ReportTemplate\\TKB0000026_Báo cáo chi tiết viện phí nội trú theo từng bệnh nhân.xlsx","EXTENSION":"xlsx"}' from dual where not exists (select 1 from sar_report_template where report_template_code = 'TKB0000036');
commit;

-- them dieu kien loc TKB0000036
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'TKB0000036' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000001'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'TKB0000036') ), 'Thời gian', '"TIME_FROM":{0},"TIME_TO":{1}', null FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'TKB0000036') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000001') AND JSON_OUTPUT like '%"TIME_FROM":{0},"TIME_TO":{1}%'));
commit;

--them dieu kien loc MRS00153
insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,IS_ACTIVE)  select (select id from sar_report_type where report_type_code = 'MRS00153'),(select id from sar_form_field where form_field_code = 'FTHIS000016'),(select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00153')),'tủ trực xuất','"MEDI_STOCK_CABINET_IDs":{0}','0','1' from dual where not exists(select 1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00153') and json_output like '"MEDI_STOCK_CABINET_IDs":{0}%');
commit;

-- them dieu kien loc MRS00153
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00153' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000019'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00153') ), 'Không lấy dữ liệu luân chuyển kho', ''||chr(34)||'IS_NOT_GET_DATA_STS'||chr(34)||':{0}_OUTPUT0:true', null FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00153') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000019') AND JSON_OUTPUT like '%'||chr(34)||'IS_NOT_GET_DATA_STS'||chr(34)||':{0}_OUTPUT0:true%'));
commit;

--them bieu bao cao MRS00923
insert into SAR_REPORT_TYPE(REPORT_TYPE_CODE,REPORT_TYPE_NAME,DESCRIPTION) values('MRS00923','Báo cáo tổng hợp nộp tiền BN nội trú theo dịch vụ','');
 --them mau chi tiet MRS00923a
insert into sar_report_template(report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL) select (select id from sar_report_type where report_type_code = 'MRS00923'),'MRS00923a','Báo cáo tổng hợp bệnh nhân khám tư vấn','{"FILE_NAME":"MRS00923_BaoCaoTongHopBienLaiThuTien.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\MRS00923_BaoCaoTongHopBienLaiThuTien.xlsx","EXTENSION":""}' from dual where not exists (select 1 from sar_report_template where report_template_code = 'MRS00923');
commit;
 -- them dieu kien loc MRS00923
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00923' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000001'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00923') ), '', ''||chr(34)||'TIME_FROM'||chr(34)||':{0},'||chr(34)||'TIME_TO'||chr(34)||':{1}', 1 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00923') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000001') AND JSON_OUTPUT like '%'||chr(34)||'TIME_FROM'||chr(34)||':{0},'||chr(34)||'TIME_TO'||chr(34)||':{1}%'));
commit;

--them dieu kien loc MRS00923
insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,IS_ACTIVE)  select (select id from sar_report_type where report_type_code = 'MRS00923'),(select id from sar_form_field where form_field_code = 'FTHIS000016'),(select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00923')),'khoa chỉ định','"REQUEST_DEPARTMENT_IDs":{0}','0','1' from dual where not exists(select 1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00923') and json_output like '"REQUEST_DEPARTMENT_IDs":{0}%');
commit;


--them dieu kien loc MRS00923
insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,IS_ACTIVE)  select (select id from sar_report_type where report_type_code = 'MRS00923'),(select id from sar_form_field where form_field_code = 'FTHIS000016'),(select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00923')),'khoa thực hiện','"EXECUTE_DEPARTMENT_IDs":{0}','0','1' from dual where not exists(select 1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00923') and json_output like '"EXECUTE_DEPARTMENT_IDs":{0}%');
commit;

--them dieu kien loc MRS00923
insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,IS_ACTIVE)  select (select id from sar_report_type where report_type_code = 'MRS00923'),(select id from sar_form_field where form_field_code = 'FTHIS000016'),(select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00923')),'phòng yêu cầu','"REQUEST_ROOM_IDs":{0}','0','1' from dual where not exists(select 1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00923') and json_output like '"REQUEST_ROOM_IDs":{0}%');
commit;

--them dieu kien loc MRS00923
insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,IS_ACTIVE)  select (select id from sar_report_type where report_type_code = 'MRS00923'),(select id from sar_form_field where form_field_code = 'FTHIS000016'),(select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00923')),'phòng chỉ định','"EXECUTE_ROOM_IDs":{0}','0','1' from dual where not exists(select 1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00923') and json_output like '"EXECUTE_ROOM_IDs":{0}%');
commit;

--them mau chi tiet MRS00468
insert into sar_report_template(report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL) select (select id from sar_report_type where report_type_code = 'MRS00468'),'MRS0046802','Danh sách bệnh nhân nội trú','{"FILE_NAME":"TKB0000026_Báo cáo chi tiết viện phí nội trú theo từng bệnh nhân.xlsx","URL":"\\Upload\\SAR\\ReportTemplate\\TKB0000026_Báo cáo chi tiết viện phí nội trú theo từng bệnh nhân.xlsx","EXTENSION":"xlsx"}' from dual where not exists (select 1 from sar_report_template where report_template_code = 'MRS0046802');
commit;