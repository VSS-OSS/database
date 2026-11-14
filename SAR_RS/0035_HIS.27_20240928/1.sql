 --them bieu bao cao MRS00916
insert into SAR_REPORT_TYPE(REPORT_TYPE_CODE,REPORT_TYPE_NAME,DESCRIPTION) values('MRS00916','Báo cáo kê nghiên cứu phục vụ kháng sinh','');
commit;
 --them mau chi tiet MRS0091601
insert into sar_report_template(report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL) select (select id from sar_report_type where report_type_code = 'MRS00916'),'MRS0091601','Báo cáo nghiên cứu phục vụ kháng sinh','{"FILE_NAME":"MRS00916_Báo cáo nghiên cứu kháng sinh_MRS0091601_Báo cáo phục vụ nghiên cứu kháng sinh.xlsx","URL":"\\Upload\\SAR\\ReportTemplate\\MRS00916_Báo cáo nghiên cứu kháng sinh_MRS0091601_Báo cáo phục vụ nghiên cứu kháng sinh.xlsx","EXTENSION":"xlsx"}' from dual where not exists (select 1 from sar_report_template where report_template_code = 'MRS00916');
commit;
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00916' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000001'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00916') ), 'Thời gian: ', ''||chr(34)||'TIME_FROM'||chr(34)||':{0},'||chr(34)||'TIME_TO'||chr(34)||':{1}', 1 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00916') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000001') AND JSON_OUTPUT like '%'||chr(34)||'TIME_FROM'||chr(34)||':{0},'||chr(34)||'TIME_TO'||chr(34)||':{1}%'));
commit;


