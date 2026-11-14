UPDATE HIS_CONFIG SET KEY = 'MOS.BHYT.EXCEED_DAY_ALLOW_FOR_IN_PATIENT', DESCRIPTION = 'Số ngày tối đa cho phép bệnh nhân điều trị nội trú được hưởng BHYT sau khi hết hạn thẻ (theo nghị định 146/2018)'
WHERE KEY = 'MOS.BHYT.EXCEED_DAY_ALLOW';

insert into his_gender (id,gender_code,gender_name) values (3,'03','Không xác định');
INSERT INTO "HIS_RS"."HIS_TREATMENT_TYPE" (ID, TREATMENT_TYPE_CODE, TREATMENT_TYPE_NAME, HEIN_TREATMENT_TYPE_CODE) VALUES ('4', '04', 'Điều trị ban ngày', 'DT');

-- Thêm nhóm loại báo cáo 635
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00635','Thủ thuật','TT' from dual where not exists( select 1 from his_report_type_cat where report_type_code='MRS00635' and category_code='TT');
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00635','Phẫu thuật','PT' from dual where not exists( select 1 from his_report_type_cat where report_type_code='MRS00635' and category_code='PT');
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00635','Thăm dò chức năng','TDCN' from dual where not exists( select 1 from his_report_type_cat where report_type_code='MRS00635' and category_code='TDCN');
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00635','Nội soi','NS' from dual where not exists( select 1 from his_report_type_cat where report_type_code='MRS00635' and category_code='NS');
insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00635','Siêu âm','SA' from dual where not exists( select 1 from his_report_type_cat where report_type_code='MRS00635' and category_code='SA');


INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('2', 'HIS.Desktop.Plugins.Vaccination');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('1', 'HIS.Desktop.Plugins.VaccinationExam');
