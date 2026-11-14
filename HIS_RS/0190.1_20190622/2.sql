WHENEVER SQLERROR EXIT FAILURE

update his_room_type set room_type_name = 'Phòng khám/cls/pttt' where id = 1;
INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION,BRANCH_ID) VALUES ('HIS.Desktop.Plugins.AssignPrescription.IsAutoTickExpendWithAssignPresPTTT','','1','Cấu hình: có tự động hao phí khi kê ở PTTT hay không?. Để 1: có, khác 1: không (mặc định có)',NULL);
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('4', 'HIS.Desktop.Plugins.KidneyShiftSchedule');
