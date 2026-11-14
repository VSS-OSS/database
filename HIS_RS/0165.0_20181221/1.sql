insert into his_report_type_cat (report_type_code, category_name,category_code) select 'MRS00556','Điện não và đo mật độ xương','ECG' from dual
where not exists( select 1 from his_report_type_cat where report_type_code='MRS00556' and category_code='ECG');

INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('4', 'EMR.Desktop.Plugins.EmrViewerList');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('1', 'EMR.Desktop.Plugins.EmrViewerList');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('5', 'EMR.Desktop.Plugins.EmrViewerList');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('3', 'EMR.Desktop.Plugins.EmrViewerList');