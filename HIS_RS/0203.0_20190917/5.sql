WHENEVER SQLERROR EXIT FAILURE

UPDATE HIS_CONFIG SET DESCRIPTION = 'Các STT "để dành" ngăn cách nhau bằng dấu phẩy (lưu ý: không chứa khoảng trắng). Hệ thống khi tự sinh STT sẽ bỏ qua các STT này' WHERE KEY = 'MOS.HIS_SERVICE_REQ.RESERVED_NUM_ORDER';
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('2','HIS.Desktop.Plugins.PharmacyCashier');
