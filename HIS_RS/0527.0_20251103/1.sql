INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.PAYMENT.QR.CREATE_PAYMENT_TRANSACTION', '',
'Mô tả: Loại giao dịch khi thanh toán QR nếu loại yêu cầu thanh toán TRANS_REQ_TYPE là 1(Yêu cầu thanh toán theo từng y lệnh(có gắn dịch vụ)) hoặc 2 (Yêu cầu thanh toán theo số tiền còn thiếu (có gắn với dịch vụ)) hoặc 3 (Yêu cầu thanh toán theo tổng số tiền còn thiếu (không gắn với dịch vụ))'|| CHR(13) || CHR(10) ||
'1: Tạo loại giao dịch là thanh toán (TRANSACTION_TYPE_ID = 3)' || CHR(13) || CHR(10) ||
'Khác 1: Tạo loại giao dịch là tạm ứng (TRANSACTION_TYPE_ID = 1)', '01203',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.PAYMENT.QR.CREATE_PAYMENT_TRANSACTION');
COMMIT;