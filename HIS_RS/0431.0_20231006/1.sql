INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.Library.ElectronicBill.Template.SplitServicesWithVat', '', 
'Cấu hình tách dịch vụ có VAT ra khỏi nhóm dịch vụ.'|| CHR(13) || CHR(10) ||
'Giá trị 1: Tách dịch vụ có VAT.' || CHR(13) || CHR(10) ||
'Giá trị khác 1: không tách.', '01069', 
'HIS.Desktop.Plugins.TransactionList,HIS.Desktop.Plugins.TransactionEInvoice,HIS.Desktop.Plugins.TransactionBill,HIS.Desktop.Plugins.TransactionBillTwoInOne,HIS.Desktop.Plugins.EInvoiceCreate,HIS.Desktop.Plugins.ElectronicBillTotal,HIS.Desktop.Plugins.MedicineSaleBill'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Library.ElectronicBill.Template.SplitServicesWithVat');
