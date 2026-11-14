INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.EXECUTE_ROOM.CALL_PATIENT_FORMAT','1','Cấu trúc gọi bệnh nhân tại phòng xử lý
1: Gọi theo Tên bệnh nhân và số thứ tự
2: Gọi theo Tên bệnh nhân và năm sinh
3: Gọi theo Tên bệnh nhân và cả số thứ tự và năm sinh)');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('2','HIS.Desktop.Plugins.HistoryMedicine');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('2', 'HIS.Desktop.Plugins.HistoryMaterial');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('1', 'HIS.Desktop.Plugins.PublicMedicineGeneral');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('4', 'HIS.Desktop.Plugins.PublicMedicineGeneral');