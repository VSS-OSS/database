INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
    'HIS.Desktop.Plugins.PaymentQrCode.DLTWInfo',
    '',
    'Cấu hình QR của viện DLTW trung gian' || CHR(13) || CHR(10) ||
    '{"userNameOrEmailAddress":"his_test","password":"his_test","orderType":"5","paymentGateway":"1","idBankAccount":"","orderInfo":"Thanh toan vien phi","ipAddress":"14.232.245.33","returnUrl":"https://mostest.onelink.vn/api/HisTransReq/QrPaymentDLTW","locale":"VN"}',
    '01310',
    ''
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'HIS.Desktop.Plugins.PaymentQrCode.DLTWInfo'
);

COMMIT;