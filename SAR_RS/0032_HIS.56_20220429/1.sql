delete from sar_rety_fofi where report_type_id = (select id from sar_report_type where report_type_code='MRS00347') and json_output like '%IS_NOT_REQUIRED_DETAIL%';

--them dieu kien loc mrs00347
insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,IS_ACTIVE)  select (select id from sar_report_type where report_type_code = 'MRS00347'),(select id from sar_form_field where form_field_code = 'FTHIS000019'),(select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00347') ),'Không lấy chi tiết','"IS_NOT_REQUIRED_DETAIL":{0}_OUTPUT0:true','0','1' from dual where not exists(select 1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00347') and json_output like '%"IS_NOT_REQUIRED_DETAIL":%');
commit;
 -- them dieu kien loc MRS00347
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00347' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000016'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00347') ), 'Loại ra viện', '"TREATMENT_END_TYPE_IDs":{0}', null FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00347') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000016') AND JSON_OUTPUT like '%TREATMENT_END_TYPE_IDs%'));
commit;

 -- them dieu kien loc MRS00296a
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00296a' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000019'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00296a') ), 'Lấy khám theo người tư vấn khám', '"EXAM_IS_CONSULT":{0}', null FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00296a') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000019') AND JSON_OUTPUT like '%EXAM_IS_CONSULT%'));
commit;

 -- them dieu kien loc MRS00555
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00555' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000019'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00555') ), 'Tính số giường bệnh nhân nằm của các khoa', '"IS_COUNT_BED_LOG":{0}', null FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00555') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000019') AND JSON_OUTPUT like '%IS_COUNT_BED_LOG%'));
commit;

