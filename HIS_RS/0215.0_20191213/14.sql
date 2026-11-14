--script hangpt gui
--loi uk dong dau tien (ko sao)
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.TransactionRepay.AllowAfterLocking','0','1: Cho phép hoàn ứng sau khi duyệt khóa viện phí hay duyệt khóa bảo hiểm. 0: Không cho phép.','HIS.Desktop.Plugins.TransactionRepay');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.Library.ElectronicBill.NameOption','','Cấu hình hiển thị tên người mua hệ thống hóa đơn điện tử vnpt
1- Hiển thị họ tên tại trường người mua hàng
khác 1: Hiển thị họ tên tại trường tên đơn vị','HIS.Desktop.Plugins.TransactionBill');

INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('6', 'HIS.Desktop.Plugins.TransactionDebtCollect');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('6', 'HIS.Desktop.Plugins.TransactionDebt');