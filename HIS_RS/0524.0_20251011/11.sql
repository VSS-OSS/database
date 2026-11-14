INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.TransactionBill.AutoReplaceInvoiceOnCancel', '',
'Mô tả: Tự động tạo hóa đơn thay thế khi hủy giao dịch'|| CHR(13) || CHR(10) ||
'- 1: Có' || CHR(13) || CHR(10) ||
'- Khác 1: Không', '01199',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.TransactionBill.AutoReplaceInvoiceOnCancel');
COMMIT;