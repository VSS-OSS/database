INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.TreatmentFinish.AutoCheckAndDisable.ExportXmlCollinear','','Cấu hình tự động tích vào check xuất XML thông tuyến tại chức năng kết thúc điều trị' || CHR(13) || CHR(10) ||
'1: Luôn tick xuất XML và disable không cho sửa' || CHR(13) || CHR(10) ||
'Khác 1: Enable check và Lưu theo trạng thái sử dụng trước đó',',HIS.Desktop.Plugins.TreatmentFinish,');

INSERT INTO HIS_ROOM_TYPE_MODULE (ROOM_TYPE_ID,MODULE_LINK) VALUES (6,'HIS.Desktop.Plugins.CallPatientCashierTwo');

COMMIT;
