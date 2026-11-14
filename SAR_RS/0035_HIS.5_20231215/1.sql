 --them bieu bao cao
insert into SAR_REPORT_TYPE(REPORT_TYPE_CODE,REPORT_TYPE_NAME,DESCRIPTION) values('TKB0000007','Kết quả xét nghiệm vi sinh','');
 --them mau chi tiet TKB0000007a
insert into sar_report_template(report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL) select (select id from sar_report_type where report_type_code = 'TKB0000007'),'TKB0000007a','Báo cáo kết quả nuôi cấy và kháng sinh đồ','{"FILE_NAME":"TKB0000007a_KetQuaXetNghiemViSinh_KhangSinhDo.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\TKB0000007a_KetQuaXetNghiemViSinh_KhangSinhDo.xlsx","EXTENSION":""}' from dual where not exists (select 1 from sar_report_template where report_template_code = 'TKB0000007a');
commit;

 -- them dieu kien loc TKB0000007
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'TKB0000007' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000001'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'TKB0000007') ), 'Thời gian:', ''||chr(34)||'TIME_FROM'||chr(34)||':{0},'||chr(34)||'TIME_TO'||chr(34)||':{1}', null FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'TKB0000007') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000001') AND JSON_OUTPUT like '%'||chr(34)||'TIME_FROM'||chr(34)||':{0},'||chr(34)||'TIME_TO'||chr(34)||':{1}%'));
commit;
