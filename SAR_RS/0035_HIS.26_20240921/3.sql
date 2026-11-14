insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,IS_ACTIVE)  select (select id from sar_report_type where report_type_code = 'MRS00914'),(select id from sar_form_field where form_field_code = 'FTHIS000006'),(select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00914') ),'Mã hoạt chất:','"EXACT_ACTIVE_INGREDIENT":{0}_OUTPUT0:151','0','1' from dual where not exists(select 1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00914') and json_output like '"EXACT_ACTIVE_INGREDIENT":{0}%');
commit;

--Xóa điều kiện Đối tượng BN chọn 1 giá trị MRS315
DELETE FROM SAR_RETY_FOFI WHERE  JSON_OUTPUT LIKE '%"PATIENT_TYPE_ID":{0}%' AND REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00315');

--them dieu kien loc MRS00315
insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,IS_ACTIVE)  select (select id from sar_report_type where report_type_code = 'MRS00315'),(select id from sar_form_field where form_field_code = 'FTHIS000016'),(select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00315')),'ĐT bệnh nhân','"PATIENT_TYPE_IDs":{0}','1','1' from dual where not exists(select 1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00315') and json_output like '"PATIENT_TYPE_IDs":{0}%');
commit;

--Xóa điều kiện Đối tượng BN chọn 1 giá trị MRS318
DELETE FROM SAR_RETY_FOFI WHERE  JSON_OUTPUT LIKE '%"PATIENT_TYPE_ID":{0}%' AND REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00318');

--them dieu kien loc MRS00318
insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,IS_ACTIVE)  select (select id from sar_report_type where report_type_code = 'MRS00318'),(select id from sar_form_field where form_field_code = 'FTHIS000016'),(select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00318')),'ĐT bệnh nhân','"PATIENT_TYPE_IDs":{0}','1','1' from dual where not exists(select 1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00318') and json_output like '"PATIENT_TYPE_IDs":{0}%');
commit;