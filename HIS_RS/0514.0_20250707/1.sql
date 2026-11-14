INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.PaymentQrCode.NAPASInfo', '', 
'Khai báo các tham số phục vụ tạo mã QR thanh toán do NAPAS cung cấp. Các tham số phân cách nhau bởi dấu , theo định dạng sau:'|| CHR(13) || CHR(10) ||
'{"PayLoad":"mã phiên bản(01)",' || CHR(13) || CHR(10) ||
'"methodCode": "phương thức khởi tạo(12)",' || CHR(13) || CHR(10) ||
'"guid": "Mã định danh phương thức(A000000727)",' || CHR(13) || CHR(10) ||
'"acquierOrBnb":"Mã định danh ngân hàng PVDB(971133)",' || CHR(13) || CHR(10) ||
'"merchantOrConsumer":"Mã điểm thu(NPVSVSMVSM01)",' || CHR(13) || CHR(10) ||
'"qrType":"Hình thức QR (QRIBFTTA)",' || CHR(13) || CHR(10) ||
'"Ccy":"mã tiền tệ (704)",' || CHR(13) || CHR(10) ||
'"countryCode":"Mã code quốc gia (VN)",' || CHR(13) || CHR(10) ||
'"GenQrMethod":"Hình thưc genQR. OPEN_API: HIS gọi api của BIDV để gen QR. LOCAL hoặc rỗng: HIS tự gen QR theo chuẩn QRCode"}' || CHR(13) || CHR(10) ||
'Ví dụ: ' || CHR(13) || CHR(10) ||
'{"PayLoad":"01","methodCode": "12","guid": "A000000727","acquierOrBnb":"971133","merchantOrConsumer":"NPVSVSMVSM01","qrType":"QRIBFTTA","Ccy":"704","countryCode":"VN","GenQrMethod":"OPEN_API"}', 
'01175',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.PaymentQrCode.NAPASInfo');
COMMIT;