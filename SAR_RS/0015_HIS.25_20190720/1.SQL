-- Thêm cho Báo cáo 659
INSERT INTO SAR_REPORT_TYPE (REPORT_TYPE_CODE,REPORT_TYPE_NAME,DESCRIPTION) VALUES ('MRS00659','Sổ quản lý mẫu bệnh phẩm','Kiểm soát quy trình lấy mẫu, nhận mẫu, trả kết quả, nhận kết quả.');

INSERT INTO SAR_REPORT_TEMPLATE (REPORT_TEMPLATE_CODE,REPORT_TEMPLATE_NAME,REPORT_TYPE_ID,REPORT_TEMPLATE_URL) VALUES ('MRS0065901','Sổ quản lý mẫu bệnh phẩm',(SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE ='MRS00659'),'{"FILE_NAME":"MRS00659_SoQuanLyMauBenhPham.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\MRS00659_SoQuanLyMauBenhPham.xlsx","EXTENSION":""}');

INSERT INTO SAR_RETY_FOFI(REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values((SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00659'),(SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000001'),4,'','"TIME_FROM":{0},"TIME_TO":{1}',1);

-- Thêm cho Báo cáo 188
INSERT INTO SAR_RETY_FOFI(REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values((SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00188'),(SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000009'),5,'','"PATIENT_TYPE_ID":{0}',null);


-- Thêm cho Báo cáo 24
INSERT INTO SAR_REPORT_TEMPLATE (REPORT_TEMPLATE_CODE,REPORT_TEMPLATE_NAME,REPORT_TYPE_ID,REPORT_TEMPLATE_URL) VALUES ('MRS0002408','Tổng hợp doanh thu',(SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE ='MRS00024'),'{"FILE_NAME":"MRS00024__ChiTietDvTheoBacSi.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\MRS00024__ChiTietDvTheoBacSi.xlsx","EXTENSION":""}');

UPDATE SAR_RETY_FOFI SET IS_REQUIRE = null WHERE REPORT_TYPE_ID = (SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00024') AND FORM_FIELD_ID = (SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000016') AND JSON_OUTPUT = '"TREATMENT_TYPE_IDs":{0}';

insert into sar_report_template (report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL) values((select id from sar_report_type where report_type_code = 'MRS00105'),'MRS0010504','Xu?t nh?p t?n ki?m kê','{"FILE_NAME":"MRS00105_XNT_TonKiemKe.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\MRS00105_XNT_TonKiemKe.xlsx","EXTENSION":""}');
insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values((select id from sar_report_type where report_type_code = 'MRS00475'),(select id from sar_form_field where form_field_code = 'FTHIS000009'),(select max(num_order)+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00475') ),'Khoa chỉ định:','"REQUEST_DEPARTMENT_ID":{0}','0');
insert into sar_report_template (report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL) values((select id from sar_report_type where report_type_code = 'MRS00354'),'MRS0035402','Doanh thu theo khoa chỉ định','{"FILE_NAME":"MRS00354_DoanhThuTheoKhoaChiDinh.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\MRS00354_DoanhThuTheoKhoaChiDinh.xlsx","EXTENSION":""}');
insert into sar_report_template (report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL) values((select id from sar_report_type where report_type_code = 'MRS00584'),'MRS0058404','Xuất nhập tồn kiểm kê','{"FILE_NAME":"MRS00584_XNT_TonKiemKe.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\MRS00584_XNT_TonKiemKe.xlsx","EXTENSION":""}');
insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values((select id from sar_report_type where report_type_code = 'MRS00544'),(select id from sar_form_field where form_field_code = 'FTHIS000019'),(select max(num_order)+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00544') ),'Tách tuyến','"IS_ROUTE":{0}','0');