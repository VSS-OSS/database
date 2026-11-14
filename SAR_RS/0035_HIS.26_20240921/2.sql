 --them bieu bao cao MRS00913
insert into SAR_REPORT_TYPE(REPORT_TYPE_CODE,REPORT_TYPE_NAME,DESCRIPTION) values('MRS00913','Báo cáo kê đơn thuốc trùng nhóm hoạt chất','');
commit;
 --them mau chi tiet MRS0090701
insert into sar_report_template(report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL) select (select id from sar_report_type where report_type_code = 'MRS00913'),'MRS0091301','Báo cáo kê đơn thuốc trùng nhóm hoạt chất','{"FILE_NAME":"MRS00913_Báo cáo kê đơn thuốc trùng nhóm hoạt chất_MRS0091301_Báo cáo kê đơn thuốc trùng nhóm hoạt chất.xlsx","URL":"\\Upload\\SAR\\ReportTemplate\\MRS00913_Báo cáo kê đơn thuốc trùng nhóm hoạt chất_MRS0091301_Báo cáo kê đơn thuốc trùng nhóm hoạt chất.xlsx","EXTENSION":"xlsx"}' from dual where not exists (select 1 from sar_report_template where report_template_code = 'MRS00913');
commit;
 -- them dieu kien loc MRS00913
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00913' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000001'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00913') ), 'Thời gian: ', ''||chr(34)||'TIME_FROM'||chr(34)||':{0},'||chr(34)||'TIME_TO'||chr(34)||':{1}', 1 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00913') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000001') AND JSON_OUTPUT like '%'||chr(34)||'TIME_FROM'||chr(34)||':{0},'||chr(34)||'TIME_TO'||chr(34)||':{1}%'));
commit;

--them dieu kien loc loai thoi gian
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00913' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000009'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00913') ), 'Loại thời gian:', '"INPUT_DATA_ID_TIME_TYPE":{0},"TIME_TYPE_DATA":"Vào viện,Chỉ định,Ra viện"_OUTPUT0:001', null FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00913') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000009') AND JSON_OUTPUT like '%INPUT_DATA_ID_TIME_TYPE":{0}%'));
commit;

