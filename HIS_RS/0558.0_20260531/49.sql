INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.HIS_TRANS_REQ.DELETE_TRANSACTION_ON_QR_CANCEL', '',
'Cấu hình xóa giao dịch khi không thanh toán QR' || CHR(13) || CHR(10) ||
    '1: Hiển thị thông báo xóa giao dich' || CHR(13) || CHR(10) || 
    '2: Tự động xóa' || CHR(13) || CHR(10) || 
    'Khác: không xóa giao dịch',
'01301',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.HIS_TRANS_REQ.DELETE_TRANSACTION_ON_QR_CANCEL');
COMMIT;