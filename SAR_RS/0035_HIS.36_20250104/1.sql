
 --them bieu bao cao MRS00922
insert into SAR_REPORT_TYPE(REPORT_TYPE_CODE,REPORT_TYPE_NAME,DESCRIPTION) values('MRS00922','Tổng hợp chi phí bình quân nội trú so với kỳ trước, cùng kỳ năm trước','');
 --them mau chi tiet MRS00922a
insert into sar_report_template(report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL) select (select id from sar_report_type where report_type_code = 'MRS00922'),'MRS00922a','Tổng hợp chi phí bình quân nội trú so với kỳ trước, cùng kỳ năm trước','{"FILE_NAME":"MRS00922_BaoCaoTongChiPhiBinhQuanKhamBenhChuaBenhNoiTruSoVoiKyTruocLienKeVaCungKyNamTruoc.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\MRS00922_BaoCaoTongChiPhiBinhQuanKhamBenhChuaBenhNoiTruSoVoiKyTruocLienKeVaCungKyNamTruoc.xlsx","EXTENSION":""}' from dual where not exists (select 1 from sar_report_template where report_template_code = 'MRS00922');
commit;

 -- them dieu kien loc MRS00922
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT 
(SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00922' ), 
(SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000001'), 
(select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00922')), '', ''||chr(34)||'TIME_FROM'||chr(34)||':{0},'||chr(34)||'TIME_TO'||chr(34)||':{1}', 1 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00922') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000001') AND JSON_OUTPUT like '%'||chr(34)||'TIME_FROM'||chr(34)||':{0},'||chr(34)||'TIME_TO'||chr(34)||':{1}%'));
commit;


 -- them dieu kien loc khoa MRS00922 
insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,IS_ACTIVE)  select (select id from sar_report_type where report_type_code = 'MRS00921'),(select id from sar_form_field where form_field_code = 'FTHIS000016'),(select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00921')),'khoa','"DEPARTMENT_IDs":{0}','0','1' from dual where not exists(select 1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00921') and json_output like '"DEPARTMENT_IDs":{0}%');
commit;

--them dieu kien loc chi nhanh
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00921' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000009'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00921') ), 'Chi nhánh:', '"BRANCH_ID":{0},_OUTPUT0:01', null FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00921') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000009') AND JSON_OUTPUT like '%BRANCH_ID":{0}%'));
commit;