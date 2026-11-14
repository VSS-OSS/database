INSERT INTO HIS_ROOM_TYPE_MODULE (ROOM_TYPE_ID, MODULE_LINK) VALUES (3,'HIS.Desktop.Plugins.ListPresBloodConfirm');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_EXP_MEST.MUST_CONFIRM_BEFORE_APPROVE.OPTION', '0', 
('Tùy chọn xác nhận phiếu xuất trước khi duyệt:' || CHR(13) || CHR(10) ||
'1 - Phải xác nhận trước khi duyệt phiếu xuất áp dụng với phiếu xuất đơn máu.'  || CHR(13) || CHR(10) ||
'0 - Không cần xác nhận.' || CHR(13) || CHR(10) ||
'Mặc định là 0.'), 'HIS.Desktop.Plugins.HisExportMestMedicine');

COMMIT;