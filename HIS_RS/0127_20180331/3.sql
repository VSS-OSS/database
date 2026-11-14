INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) VALUES  ('HIS.Desktop.Plugins.CallPatient.PatientNotCLS','1','0','Lọc bệnh nhân kết luận không quan tâm trạng thái dịch vụ CLS   1 - không lọc theo trạng thái CLS    0 - Có lọc theo trạng thái CLS'); --ngocnt

--ninhdd
INSERT INTO HIS_CONFIG (KEY,DESCRIPTION) VALUES ('MRS.HIS_RS.HIS_ROOM.ROOM_CODE.KTNG','Mã các phòng khoa KTNG');
INSERT INTO HIS_CONFIG (KEY,DESCRIPTION) VALUES ('MRS.HIS_RS.HIS_ROOM.ROOM_CODE.KTS','Mã các phòng khoa KTS');
INSERT INTO HIS_CONFIG (KEY,DESCRIPTION) VALUES ('MRS.HIS_RS.HIS_ROOM.ROOM_CODE.KCC','Mã các phòng khoa KCC');
INSERT INTO HIS_CONFIG (KEY,DESCRIPTION) VALUES ('MRS.MRS_504.DEPARTMENT_CODE__TNT','Các khoa điều trị TNT');
INSERT INTO HIS_CONFIG (KEY,DESCRIPTION) VALUES ('MRS.MRS_504.DEPARTMENT_CODE__NTR','Các khoa điều trị nội trú');
INSERT INTO HIS_CONFIG (KEY,DESCRIPTION) VALUES ('MRS.MRS_504.DEPARTMENT_CODE__KKB','Các khoa điều trị KKB');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE) VALUES ('MRS.HIS_EXP_MEST_REASON.EXP_MEST_REASON_CODE__01','01');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE) VALUES ('MRS.HIS_EXP_MEST_REASON.EXP_MEST_REASON_CODE__02','02');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE) VALUES ('MRS.HIS_EXP_MEST_REASON.EXP_MEST_REASON_CODE__03','03');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE) VALUES ('MRS.HIS_EXP_MEST_REASON.EXP_MEST_REASON_CODE__04','04');
insert into his_config (key,DEFAULT_VALUE, value,description) values ('HIS_RS.HIS_MEDI_STOCK.487_EXE_SERVICE_ROOM_CODE_01','','','Phòng thực hiện 01');
insert into his_config (key,DEFAULT_VALUE, value,description) values ('HIS_RS.HIS_MEDI_STOCK.487_EXE_SERVICE_ROOM_CODE_02','','','Phòng thực hiện 02');
insert into his_config (key,DEFAULT_VALUE, value,description) values ('HIS_RS.HIS_MEDI_STOCK.487_EXE_SERVICE_ROOM_CODE_03','','','Phòng thực hiện 03');
insert into his_config (key,DEFAULT_VALUE, value,description) values ('HIS_RS.HIS_MEDI_STOCK.487_EXE_SERVICE_ROOM_CODE_04','','','Phòng thực hiện 04');
insert into his_config (key,DEFAULT_VALUE, value,description) values ('HIS_RS.HIS_MEDI_STOCK.487_EXE_SERVICE_ROOM_CODE_05','','','Phòng thực hiện 05');
insert into his_config (key,DEFAULT_VALUE, value,description) values ('HIS_RS.HIS_MEDI_STOCK.487_EXE_SERVICE_ROOM_CODE_06','','','Phòng thực hiện 06');
insert into his_config (key,DEFAULT_VALUE, value,description) values ('HIS_RS.HIS_MEDI_STOCK.487_EXE_SERVICE_ROOM_CODE_07','','','Phòng thực hiện 07');
insert into his_config (key,DEFAULT_VALUE, value,description) values ('HIS_RS.HIS_MEDI_STOCK.487_EXE_SERVICE_ROOM_CODE_08','','','Phòng thực hiện 08');
insert into his_config (key,DEFAULT_VALUE, value,description) values ('HIS_RS.HIS_MEDI_STOCK.487_EXE_SERVICE_ROOM_CODE_09','','','Phòng thực hiện 09');
insert into his_config (key,DEFAULT_VALUE, value,description) values ('HIS_RS.HIS_MEDI_STOCK.487_EXE_SERVICE_ROOM_CODE_10','','','Phòng thực hiện 10');
insert into his_config (key,DEFAULT_VALUE, value,description) values ('HIS_RS.HIS_MEDI_STOCK.487_EXE_SERVICE_ROOM_CODE_11','','','Phòng thực hiện 11');
insert into his_config (key,DEFAULT_VALUE, value,description) values ('HIS_RS.HIS_MEDI_STOCK.487_EXE_SERVICE_ROOM_CODE_12','','','Phòng thực hiện 12');
insert into his_config (key,DEFAULT_VALUE, value,description) values ('HIS_RS.HIS_MEDI_STOCK.487_EXE_SERVICE_ROOM_CODE_13','','','Phòng thực hiện 13');
insert into his_config (key,DEFAULT_VALUE, value,description) values ('HIS_RS.HIS_MEDI_STOCK.487_EXE_SERVICE_ROOM_CODE_14','','','Phòng thực hiện 14');
insert into his_config (key,DEFAULT_VALUE, value,description) values ('HIS_RS.HIS_MEDI_STOCK.487_EXE_SERVICE_ROOM_CODE_15','','','Phòng thực hiện 15');
insert into his_config (key,DEFAULT_VALUE, value,description) values ('HIS_RS.HIS_MEDI_STOCK.487_EXE_SERVICE_ROOM_CODE_16','','','Phòng thực hiện 16');
insert into his_config (key,DEFAULT_VALUE, value,description) values ('HIS_RS.HIS_MEDI_STOCK.487_EXE_SERVICE_ROOM_CODE_17','','','Phòng thực hiện 17');
insert into his_config (key,DEFAULT_VALUE, value,description) values ('HIS_RS.HIS_MEDI_STOCK.487_EXE_SERVICE_ROOM_CODE_18','','','Phòng thực hiện 18');
insert into his_config (key,DEFAULT_VALUE, value,description) values ('HIS_RS.HIS_MEDI_STOCK.487_EXE_SERVICE_ROOM_CODE_19','','','Phòng thực hiện 19');
insert into his_config (key,DEFAULT_VALUE, value,description) values ('HIS_RS.HIS_MEDI_STOCK.487_EXE_SERVICE_ROOM_CODE_20','','','Phòng thực hiện 20');

insert into his_room_type_module(room_type_id,module_link) values (1,'HIS.Desktop.Plugins.CallPatientV3');
insert into his_room_type_module(room_type_id,module_link) values (1,'HIS.Desktop.Plugins.DiimRoom'); --có thể bị lỗi đã tồn tại
commit;