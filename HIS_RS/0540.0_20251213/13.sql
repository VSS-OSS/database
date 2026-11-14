INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.TransactionTwoBill.SelectPayFormByAccountBook', '',
'1. Chọn hình thức thanh toán theo sổ hóa đơn.'|| CHR(13) || CHR(10) ||
'Khác: Không áp dụng', '01227',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.TransactionTwoBill.SelectPayFormByAccountBook');
COMMIT;