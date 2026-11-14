 --them bieu bao cao MRS00926
insert into SAR_REPORT_TYPE(REPORT_TYPE_CODE,REPORT_TYPE_NAME,DESCRIPTION) values('MRS00926','Báo cáo tổng hợp nộp tiền BN nội trú theo dịch vụ','');
 --them mau chi tiet MRS00926a
insert into sar_report_template(report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL) select (select id from sar_report_type where report_type_code = 'MRS00926'),'MRS00926a','Báo cáo tổng hợp biên lai thu tiền','{"FILE_NAME":"MRS00926_BaoCaoTongHopBienLaiThuTien.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\MRS00926_BaoCaoTongHopBienLaiThuTien.xlsx","EXTENSION":""}' from dual where not exists (select 1 from sar_report_template where report_template_code = 'MRS00926');
commit;

 -- them dieu kien loc MRS00926
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00926' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000009'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00926') ), 'Loại thời gian:', chr(34)||'INPUT_DATA_ID_TIME_TYPE'||chr(34)||':{0},'||chr(34)||'TIME_TYPE_DATA'||chr(34)||':'||chr(34)||'Chỉ định,Kết quả,Giao dịch,Lỗi,Bắt đầu y lệnh,Kết thúc y lệnh'||chr(34)||'_OUTPUT0:003', null FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00926') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000009') AND JSON_OUTPUT like '%INPUT_DATA_ID_TIME_TYPE:{0},'||chr(34)||'TIME_TYPE_DATA'||chr(34)||':'||chr(34)||'Chỉ định,Kết quả,Giao dịch,Lỗi,Bắt đầu y lệnh,Kết thúc y lệnh'||chr(34)||'_OUTPUT0:003%'));
commit;

 -- them dieu kien loc MRS00926
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00926' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000001'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00926') ), '', ''||chr(34)||'TIME_FROM'||chr(34)||':{0},'||chr(34)||'TIME_TO'||chr(34)||':{1}', 1 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00926') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000001') AND JSON_OUTPUT like '%'||chr(34)||'TIME_FROM'||chr(34)||':{0},'||chr(34)||'TIME_TO'||chr(34)||':{1}%'));
commit;

--them dieu kien loc MRS00926
insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,IS_ACTIVE)  select (select id from sar_report_type where report_type_code = 'MRS00926'),(select id from sar_form_field where form_field_code = 'FTHIS000016'),(select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00926')),'loại dịch vụ','"SERVICE_TYPE_IDs":{0}','0','1' from dual where not exists(select 1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00926') and json_output like '"SERVICE_TYPE_IDs":{0}%');
commit;

--them dieu kien loc MRS00926
insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,IS_ACTIVE)  select (select id from sar_report_type where report_type_code = 'MRS00926'),(select id from sar_form_field where form_field_code = 'FTHIS000016'),(select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00926')),'buồng','"CLINICAL_ROOM_IDs":{0}','0','1' from dual where not exists(select 1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00926') and json_output like '"CLINICAL_ROOM_IDs":{0}%');
commit;

--them dieu kien loc MRS00926
insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,IS_ACTIVE)  select (select id from sar_report_type where report_type_code = 'MRS00926'),(select id from sar_form_field where form_field_code = 'FTHIS000016'),(select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00926')),'khoa yêu cầu','"REQUEST_DEPARTMENT_IDs":{0}','0','1' from dual where not exists(select 1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00926') and json_output like '"REQUEST_DEPARTMENT_IDs":{0}%');
commit;

--them dieu kien loc MRS00926
insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,IS_ACTIVE)  select (select id from sar_report_type where report_type_code = 'MRS00926'),(select id from sar_form_field where form_field_code = 'FTHIS000016'),(select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00926')),'loại giao dịch','"TRANSACTION_TYPE_IDs":{0}','0','1' from dual where not exists(select 1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00926') and json_output like '"TRANSACTION_TYPE_IDs":{0}%');
commit;

--them dieu kien loc MRS00926
insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,IS_ACTIVE)  select (select id from sar_report_type where report_type_code = 'MRS00926'),(select id from sar_form_field where form_field_code = 'FTHIS000009'),(select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00926')),'Chi nhánh:','"BRANCH_ID":{0}','0','1' from dual where not exists(select 1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00926') and json_output like '"BRANCH_ID":{0}%');
commit;


--them dieu kien loc MRS00019
insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,IS_ACTIVE)  select (select id from sar_report_type where report_type_code = 'MRS00019'),(select id from sar_form_field where form_field_code = 'FTHIS000016'),(select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00019')),'khoa yêu cầu','"REQUEST_DEPARTMENT_IDs":{0}','0','1' from dual where not exists(select 1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00019') and json_output like '"REQUEST_DEPARTMENT_IDs":{0}%');
commit;

-- them dieu kien loc MRS00282
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00282' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000019'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00282') ), 'Thuốc', ''||chr(34)||'IS_MEDICINE'||chr(34)||':{0}_OUTPUT0:true', null FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00282') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000019') AND JSON_OUTPUT like '%'||chr(34)||'IS_MEDICINE'||chr(34)||':{0}_OUTPUT0:true%'));
commit;

-- them dieu kien loc MRS00282
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00282' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000019'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00282') ), 'Vật tư', ''||chr(34)||'IS_MATERIAL'||chr(34)||':{0}_OUTPUT0:true', null FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00282') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000019') AND JSON_OUTPUT like '%'||chr(34)||'IS_MATERIAL'||chr(34)||':{0}_OUTPUT0:true%'));
commit;

-- them dieu kien loc MRS00282
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00282' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000019'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00282') ), 'Máu', ''||chr(34)||'IS_BLOOD'||chr(34)||':{0}_OUTPUT0:true', null FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00282') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000019') AND JSON_OUTPUT like '%'||chr(34)||'IS_BLOOD'||chr(34)||':{0}_OUTPUT0:true%'));
commit;