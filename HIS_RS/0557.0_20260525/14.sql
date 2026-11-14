INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.Bank.IsSyncTransactionTimeFromBankRefund', '0',
'Cấu hình đồng bộ TRANSACTION_TIME từ thời gian bank trả về khi check hoàn tiền ngân hàng:' || CHR(13) || CHR(10) ||
'1: bật — set TRANSACTION_TIME = TransactionTime từ bank' || CHR(13) || CHR(10) ||
'0 / Khác 1 (mặc định): tắt — giữ nguyên TRANSACTION_TIME, chỉ cập nhật BANK_TRANSACTION_TIME', '01293', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.Bank.IsSyncTransactionTimeFromBankRefund');
COMMIT;