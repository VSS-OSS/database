INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.PaymentQrCode.SHBInfo', '',
'Khai báo các tham số phục vụ tạo mã QR thanh toán do SHB cung cấp. Các tham số phân cách nhau bởi dấu phẩy theo định dạng sau: '|| CHR(13) || CHR(10) ||
'{"taxNo":"mã số thuế","accountNo":"số tài khoản","prefixAlias":"tiền tố số tài khoản định danh","prefixName":"tiền tố tên tài khoản định danh","provinceCd":"mã tỉnh thành phố","saleTypeCd":"mã loại hình","expirationDate":"thời hạn"}',
'01200',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.PaymentQrCode.SHBInfo');
COMMIT;