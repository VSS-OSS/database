INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.PaymentQrCode.LPBankInfo', '', 
'Khai báo các tham số phục vụ tạo mã QR thanh toán cho ngân hàng LPBank. Theo định dạng sau:'
|| CHR(13) || CHR(10) || '{"payLoad":"01","methodCode":"12","guid":"A000000727","acquierOrBnb":"970449","merchantOrConsumer":"LPB097","qrType":"QRIBFTTA","ccy":"704","CounttryCode":"VN"}'
|| CHR(13) || CHR(10) || 'Thông tin tài khoản ảo của LPBank được khai báo trong thông tin merchantOrConsumer',
'01123',
''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.PaymentQrCode.LPBankInfo');
COMMIT;