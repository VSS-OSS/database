-- Thêm filter MRS00405
INSERT INTO SAR_RETY_FOFI(REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values((SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00405'),(SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000019'),8,'Lấy cả hồ sơ có số tiền "Phải thu" = 0','"HAS_ZERO_TOTAL_PRICE":{0}',0);
-- Thêm filter MRS00407
INSERT INTO SAR_RETY_FOFI(REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values((SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00407'),(SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000019'),8,'Lấy cả hồ sơ có số tiền "Phải thu" = 0','"HAS_ZERO_TOTAL_PRICE":{0}',0);
-- Thêm điều kiện lọc MRS00439
Insert into sar_rety_fofi (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values ((select id from sar_report_type where report_type_code = 'MRS00439'),(select id from sar_form_field where form_field_code = 'FTHIS000011'),12,'Các mã nhóm bc','"CATEGORY_CODE__XQ":"XQ","CATEGORY_CODE__MRI":"MRI","CATEGORY_CODE__CT":"CT"',0);
Insert into sar_rety_fofi (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values ((select id from sar_report_type where report_type_code = 'MRS00439'),(select id from sar_form_field where form_field_code = 'FTHIS000011'),11,'Các mã nhóm bc','"CATEGORY_CODE__PTLT":"PTLT","CATEGORY_CODE__SU_E":"SU_E","CATEGORY_CODE__SU_M":"SU_M"',0);
Insert into sar_rety_fofi (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values ((select id from sar_report_type where report_type_code = 'MRS00439'),(select id from sar_form_field where form_field_code = 'FTHIS000011'),10,'Các mã nhóm bc','"CATEGORY_CODE__GP":"GP","CATEGORY_CODE__HARD":"HARD","CATEGORY_CODE__NORMAL":"NORMAL"',0);
Insert into sar_rety_fofi (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values ((select id from sar_report_type where report_type_code = 'MRS00439'),(select id from sar_form_field where form_field_code = 'FTHIS000011'),9,'Các mã nhóm bc','"CATEGORY_CODE__SH":"SH","CATEGORY_CODE__HH":"HH","CATEGORY_CODE__VS":"VS"',0);
Insert into sar_rety_fofi (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values ((select id from sar_report_type where report_type_code = 'MRS00439'),(select id from sar_form_field where form_field_code = 'FTHIS000011'),8,'Các mã nhóm bc','"CATEGORY_CODE__SURG":"439_SURG"',0);
-- Thêm filter lọc lấy phòng khám và buồng bệnh MRS00040
INSERT INTO SAR_RETY_FOFI(REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE,IS_ACTIVE) values((SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE = 'MRS00040'),(SELECT ID FROM SAR_FORM_FIELD WHERE FORM_FIELD_CODE = 'FTHIS000016'),14,'Phòng chỉ định','"REQUEST_ROOM_IDs":{0}',0,0);
-- Thêm điều kiện lọc MRS00556
Insert into sar_rety_fofi (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values ((select id from sar_report_type where report_type_code = 'MRS00556'),(select id from sar_form_field where form_field_code = 'FTHIS000011'),7,'Các mã nhóm bc','"CATEGORY_CODE__BONE_DENSITY":"BONE"',0);

Insert into sar_rety_fofi (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values ((select id from sar_report_type where report_type_code = 'MRS00556'),(select id from sar_form_field where form_field_code = 'FTHIS000011'),15,'Các mã nhóm bc','"CATEGORY_CODE__EEG":"EEG"',0);

-- Thêm điều kiện lọc MRS00405
Insert into sar_rety_fofi (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values ((select id from sar_report_type where report_type_code = 'MRS00405'),(select id from sar_form_field where form_field_code = 'FTHIS000009'),(select max(num_order) from v_sar_rety_fofi where report_type_code = 'MRS00405')+1,'Chi nhánh:','"BRANCH_ID":{0}',1);

-- Thêm điều kiện lọc MRS00407
Insert into sar_rety_fofi (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values ((select id from sar_report_type where report_type_code = 'MRS00407'),(select id from sar_form_field where form_field_code = 'FTHIS000009'),(select max(num_order) from v_sar_rety_fofi where report_type_code = 'MRS00407')+1,'Chi nhánh:','"BRANCH_ID":{0}',1);
-- sửa filter cho MRS00622
update sar_rety_fofi set json_output = '"BRANCH_ID":{0},"DEPARTMENT_ID":{1}',IS_REQUIRE=1 where
REPORT_TYPE_ID=(select id from sar_report_type where report_type_code = 'MRS00622')
and json_output =  '"DEPARTMENT_ID":{0}';

-- Thêm điều kiện lọc MRS00512
Insert into sar_rety_fofi (REPORT_TYPE_ID,FORM_FIELD_ID,NUM_ORDER,DESCRIPTION,JSON_OUTPUT,IS_REQUIRE) values ((select id from sar_report_type where report_type_code = 'MRS00512'),(select id from sar_form_field where form_field_code = 'FTHIS000016'),(select max(num_order) from v_sar_rety_fofi where report_type_code = 'MRS00512')+1,'Diện điều trị:','"TREATMENT_TYPE_IDs":{0}',0);

-- Thêm mẫu cho MRS00590
INSERT INTO SAR_REPORT_TEMPLATE (REPORT_TEMPLATE_CODE,REPORT_TEMPLATE_NAME,REPORT_TYPE_ID,REPORT_TEMPLATE_URL) VALUES ('MRS0059002','Số lượng mắc bệnh truyền nhiễm và tử vong',(SELECT ID FROM SAR_REPORT_TYPE WHERE REPORT_TYPE_CODE ='MRS00590'),'{"FILE_NAME":"MRS00590_BaoCaoTinhHinhCacBenhTruyenNhiem_01.xlsx","URL":"\\\\Upload\\\\SAR\\\\ReportTemplate\\\\MRS00590_BaoCaoTinhHinhCacBenhTruyenNhiem_01.xlsx","EXTENSION":""}');