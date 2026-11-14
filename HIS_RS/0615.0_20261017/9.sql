INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
'HIS.Desktop.Plugins.TransactionCancel.AutoCancelBillTwoBookSession','',
'Khi hủy một giao dịch thuộc lần thanh toán hai sổ thì hỏi xác nhận và hủy kèm các giao dịch còn lại của lần thanh toán đó.' || CHR(13) || CHR(10) ||
'1 - hủy kèm các phiếu thu cùng lần thanh toán' || CHR(13) || CHR(10) ||
'2 - hủy kèm cả phiếu thu và phiếu hoàn ứng cùng lần thanh toán' || CHR(13) || CHR(10) ||
'Khác 1, 2 hoặc không đặt - chỉ hủy giao dịch đang chọn','01468','HIS.Desktop.Plugins.TransactionCancel'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.TransactionCancel.AutoCancelBillTwoBookSession');
COMMIT;
