--WHENEVER SQLERROR EXIT FAILURE
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('XML.EXPORT.4210.MATERIAL_STENT_RATIO_OPTION','0','Cấu hình tỷ lệ thanh toán trong XML đối với stent luôn là 100 hay không. 1: luôn là 100. khác 1: không đổi');

INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('2', 'HIS.Desktop.Plugins.RadixChangeCabinet');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('2', 'HIS.Desktop.Plugins.HisRadixChangeCabinetList');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('1', 'HIS.Desktop.Plugins.CallPatientSample');

--dua vao lai phong theo y cua tiencb (chay co the bi loi da ton tai UK - ko sao)
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('4', 'HIS.Desktop.Plugins.Hemodialysis');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('1', 'HIS.Desktop.Plugins.VaccinationExam');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('3', 'HIS.Desktop.Plugins.RegisterV3');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('4', 'HIS.Desktop.Plugins.CoTreatmentList');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('1', 'HIS.Desktop.Plugins.CallPatientV6');