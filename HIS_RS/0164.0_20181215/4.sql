INSERT INTO "HIS_RS"."HIS_SERVICE_TYPE" (ID, SERVICE_TYPE_CODE, SERVICE_TYPE_NAME, NUM_ORDER) VALUES ('16', 'AN', 'Suất ăn', '16');
INSERT INTO "HIS_RS"."HIS_SERVICE_REQ_TYPE" (ID, SERVICE_REQ_TYPE_CODE, SERVICE_REQ_TYPE_NAME) VALUES ('17', 'AN', 'Suất ăn');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE" (ID, ROOM_TYPE_CODE, ROOM_TYPE_NAME) VALUES ('9', 'NA', 'Nhà ăn');

update his_blood_rh set blood_rh_code = '+' where lower(blood_rh_code) = 'rh+';
update his_blood_rh set blood_rh_code = '-' where lower(blood_rh_code) = 'rh-';

insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00627','Ngoại TQ','NTQ' from dual
where not exists( select 1 from his_report_type_cat where report_type_code='MRS00627' and category_code='NTQ');