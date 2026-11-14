-- Thêm cho Báo cáo MRS00039
INSERT INTO SAR_RETY_FOFI(REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values((SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00039'),(SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000014'),9,';Tất cả;Không tính chi phí;Có tính chi phí','"IS_NOT_FEE":{0}',null);
INSERT INTO SAR_RETY_FOFI(REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values((SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00039'),(SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000014'),10,';Tất cả;Không lấy số liệu;Có lấy số liệu','"IS_NOT_GATHER_DATA":{0}',null);

-- Thêm cho Báo cáo MRS00040
INSERT INTO SAR_RETY_FOFI(REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values((SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00040'),(SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000014'),9,';Tất cả;Không tính chi phí;Có tính chi phí','"IS_NOT_FEE":{0}',null);
INSERT INTO SAR_RETY_FOFI(REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values((SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00040'),(SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000014'),10,';Tất cả;Không lấy số liệu;Có lấy số liệu','"IS_NOT_GATHER_DATA":{0}',null);


-- Thêm cho Báo cáo 656
INSERT INTO SAR_REPORT_TYPE (REPORT_TYPE_CODE,REPORT_TYPE_NAME,DESCRIPTION,REPORT_TYPE_GROUP_ID) VALUES ('MRS00656','Báo cáo thống kê theo loại PTTT','Báo cáo thông kê số lượt pttt',(select id from sar_report_type_Group where report_type_group_code = 'BHYT'));

INSERT INTO SAR_REPORT_TEMPLATE (REPORT_TEMPLATE_CODE,REPORT_TEMPLATE_NAME,REPORT_TYPE_ID,REPORT_TEMPLATE_URL) VALUES ('MRS0065601','Báo cáo thống kê theo loại PTTT',(SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE ='MRS00656'),'{"FILE_NAME":"MRS0065601_BaoCaoPtttTheoLoai.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\MRS0065601_BaoCaoPtttTheoLoai.xlsx","EXTENSION":""}');
INSERT INTO SAR_REPORT_TEMPLATE (REPORT_TEMPLATE_CODE,REPORT_TEMPLATE_NAME,REPORT_TYPE_ID,REPORT_TEMPLATE_URL) VALUES ('MRS0065602','Báo cáo thống kê theo loại PTTT gom theo khoa',(SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE ='MRS00656'),'{"FILE_NAME":"MRS0065602_BaoCaoPtttTheoKhoa.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\MRS0065602_BaoCaoPtttTheoKhoa.xlsx","EXTENSION":""}');

INSERT INTO SAR_RETY_FOFI(REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values((SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00656'),(SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000001'),4,'','"TIME_FROM":{0},"TIME_TO":{1}',1);
INSERT INTO SAR_RETY_FOFI(REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values((SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00656'),(SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000014'),9,';Tất cả;Không tính chi phí;Có tính chi phí','"IS_NOT_FEE":{0}',null);
INSERT INTO SAR_RETY_FOFI(REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values((SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00656'),(SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000014'),10,';Tất cả;Không lấy số liệu;Có lấy số liệu','"IS_NOT_GATHER_DATA":{0}',null);

INSERT INTO SAR_RETY_FOFI(REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values((SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00656'),(SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000009'),2,'Đối tượng:','"TREATMENT_TYPE_ID":{0}',null);

INSERT INTO SAR_RETY_FOFI(REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values((SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00656'),(SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000016'),2,'Khoa thực hiện:','"EXECUTE_DEPARTMENT_IDs":{0}',null);


-- Thêm cho Báo cáo MRS00314
INSERT INTO SAR_RETY_FOFI(REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values((SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00314'),(SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000014'),10,';;Khám;Nội trú, ngoại trú','"IS_KH":{0}',null);


insert into sar_report_template (report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL) values((select id from sar_report_type where report_type_code = 'MRS00330'),'MRS0033011','Tổng hợp chi phí theo đợt thanh toán','{"FILE_NAME":"MRS00330_TongHopChiPhiBenhNhanTrongDotThanhToan.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\MRS00330_TongHopChiPhiBenhNhanTrongDotThanhToan.xlsx","EXTENSION":""}');

insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values((select id from sar_report_type where report_type_code = 'MRS00330'),(select id from sar_form_field where form_field_code = 'FTHIS000009'),(select max(num_order)+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00330') ),'Điểm thu:','"EXACT_CASHIER_ROOM_ID":{0}','0');
insert into sar_rety_fofi (report_type_id,form_field_id,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values((select id from sar_report_type where report_type_code = 'MRS00330'),(select id from sar_form_field where form_field_code = 'FTHIS000009'),(select max(num_order)+1 from sar_rety_fofi where report_type_id =(select id from sar_report_type where report_type_code = 'MRS00330') ),'Người thu:','"CASHIER_LOGINNAME":{0}','0');
insert into sar_report_template (report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL) values((select id from sar_report_type where report_type_code = 'MRS00122'),'MRS0012204','Tổng hợp nhập kho nội bộ','{"FILE_NAME":"MRS00122_NhapNoiBo.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\MRS00122_NhapNoiBo.xlsx","EXTENSION":""}');
insert into sar_report_template (report_type_id, report_template_code, report_template_name,REPORT_TEMPLATE_URL) values((select id from sar_report_type where report_type_code = 'MRS00369'),'MRS0036902','Nhập các loại','{"FILE_NAME":"MRS00369_NhapCacLoai.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\MRS00369_NhapCacLoai.xlsx","EXTENSION":""}');