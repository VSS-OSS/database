--them bieu bao cao
insert into SAR_REPORT_TYPE(REPORT_TYPE_CODE,REPORT_TYPE_NAME,DESCRIPTION) values('TKB0000028','Báo cáo tổng hợp chi phí khám chữa bệnh','');

--them mau chi tiet TKB0000028
insert into sar_report_template(report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL) select (select id from sar_report_type where report_type_code = 'TKB0000028'),'TKB0000028','Báo cáo tổng hợp chi phí khám chữa bệnh','{"FILE_NAME":"TKB0000022_TKB0000022_BaoCaoGiaoDichThuTienBanThuoc_TKB0000022_TKB0072004_ThuChiVP_NoiTru_KhongDVKTC_BoSungTienKhacVaTienXHH.xlsx","URL":"\\Upload\\SAR\\ReportTemplate\\TKB0000022_TKB0000022_BaoCaoGiaoDichThuTienBanThuoc_TKB0000022_TKB0072004_ThuChiVP_NoiTru_KhongDVKTC_BoSungTienKhacVaTienXHH.xlsx","EXTENSION":"xlsx"}' from dual where not exists (select 1 from sar_report_template where report_template_code = 'TKB0000028');
commit;

-- them dieu kien loc TKB0000028
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'TKB0000028' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000001'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'TKB0000028') ), 'Thời gian', '"TIME_FROM":{0},"TIME_TO":{1}', null FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'TKB0000028') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000001') AND JSON_OUTPUT like '%"TIME_FROM":{0},"TIME_TO":{1}%'));
commit;

-- them dieu kien loc TKB0000028
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'TKB0000028' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000016'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'TKB0000028') ), 'Khoa chỉ định:', '"REQUEST_DEPARTMENT_IDs":{0}', null FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'TKB0000028') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000016') AND JSON_OUTPUT like '%"REQUEST_DEPARTMENT_IDs":{0}%'));
commit;

-- them dieu kien loc TKB0000028
INSERT INTO SAR_RETY_FOFI (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) SELECT (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'TKB0000028' ), (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000016'), (select max(nvl(num_order,0))+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'TKB0000028') ), 'Đối tượng bệnh nhân:', '"PATIENT_TYPE_IDs":{0}', null FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM SAR_RETY_FOFI WHERE (REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'TKB0000028') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000016') AND JSON_OUTPUT like '%"PATIENT_TYPE_IDs":{0}%'));
commit;