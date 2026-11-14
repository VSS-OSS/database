INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.Transaction.ShowBtnTransactionDebt', '',
'Hiển thị nút Chốt nợ tại màn hình Viện Phí'|| CHR(13) || CHR(10) ||
'- 1: Hiển thị' || CHR(13) || CHR(10) ||
'- Khác: Không hiển thị', '01266',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Transaction.ShowBtnTransactionDebt');
COMMIT;