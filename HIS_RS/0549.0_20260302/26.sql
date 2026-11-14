INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.Transaction.ShowBtnTransactionDebtCollect', '',
'Hiển thị nút Thu nợ tại màn hình Viện Phí'|| CHR(13) || CHR(10) ||
'- 1: Hiển thị' || CHR(13) || CHR(10) ||
'- Khác: Không hiển thị', '01267',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Transaction.ShowBtnTransactionDebtCollect');
COMMIT;