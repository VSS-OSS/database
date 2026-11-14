INSERT INTO HIS_CONFIG (KEY,MODULE_LINKS,DESCRIPTION)
VALUES ('HIS.Desktop.Plugins.Transaction.IsSplitTotalReceivePrice', ',HIS.Desktop.Plugins.ExecuteRoom,HIS.Desktop.Plugins.Transaction,', 'Màn hình viện phí có hiển thị tách phần phải thu/hoàn lại thành 2 dòng hay không' || CHR(13) || CHR(10) || 
'Giá trị 1: Tách' || CHR(13) || CHR(10) || 
'Giá trị khác 1: Không tách'); 

INSERT INTO HIS_CONFIG (KEY,MODULE_LINKS,DEFAULT_VALUE,DESCRIPTION)
VALUES ('Inventec.Common.DocumentViewer.PlatformOption', ',HIS.Desktop.Plugins.TransactionList,HIS.Desktop.Plugins.TransactionBill,HIS.Desktop.Plugins.TransactionBillTwoInOne,HIS.Desktop.Plugins.ElectronicBillTotal,','1', 'Cấu hình thiết lập nền tảng hiển thị nội dung văn bản' || CHR(13) || CHR(10) || 
'1: Telerik' || CHR(13) || CHR(10) || 
'2: Devexpress');

Commit;