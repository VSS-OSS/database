INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_TRANSACTION.REPAY_BY_BILL_SERVICE.PATIENT_TYPE_CODES', '',
'Danh sách mã đối tượng bệnh nhân được hoàn tiền từng dịch vụ trên giao dịch thanh toán tại Chi tiết thanh toán:'|| CHR(13) || CHR(10) ||
'Danh sách mã đối tượng (PATIENT_TYPE_CODE), cách nhau bởi dấu phẩy, ví dụ 04,SK: được hoàn tiền từng dịch vụ' || CHR(13) || CHR(10) ||
'Để trống: không áp dụng, Chi tiết thanh toán hiển thị như hiện tại', '01485',  'HIS.Desktop.Plugins.TransactionBillDetail,HIS.Desktop.Plugins.TransactionList,HIS.Desktop.Plugins.ElectronicBillTotal,HIS.Desktop.Plugins.EInvoiceCreate'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TRANSACTION.REPAY_BY_BILL_SERVICE.PATIENT_TYPE_CODES');
COMMIT;
