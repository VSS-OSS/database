INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.PaymentQrCode.CTGInfo',null , 
'Cấu hình qr của ngân hàng Vietinbank (QR của VietQR)'|| CHR(13) || CHR(10) ||
'- Với trường hợp ngân hàng Vietinbank - CTG (QR code của VietQR)' || CHR(13) || CHR(10) ||
'   + {"MerchantCode":"Mã merchant","ProviderId":"Id provider","Channel":"MOBILE","Version":"1.0.1","VACCode":"Mã VAC","TeriminalId":"Mã điểm bán","StoreId":"Mã cửa hàng"}' || CHR(13) || CHR(10) ||
'- Giá trị tại phòng: ' || CHR(13) || CHR(10) ||
'   + {"BANK":"CTG","VALUE":"{"MerchantCode":"Mã merchant","ProviderId":"Id provider","Channel":"MOBILE","Version":"1.0.1","VACCode":"Mã VAC","TeriminalId":"Mã điểm bán","StoreId":"Mã cửa hàng"}"}',
'01147',
''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.PaymentQrCode.CTGInfo');

COMMIT;