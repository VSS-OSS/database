INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.PaymentQrCode.PVCBInfo', '', 
'Khai báo các tham số phục vụ tạo mã QR thanh toán Cho hệ thống PVcombank. Các tham số phân cách nhau bởi dấu , theo định dạng sau:'
|| CHR(13) || CHR(10) || ' Mẫu dữ liệu {"payLoad":"01","methodCode":"12","guid":"A000000727","acquierOrBnb":"970412","merchantOrConsumer":"2900621130","qrType":"QRIBFTTA","ccy":"704","CounttryCode":"VN"}',
'01129',
'HIS.Desktop.Plugins.CreateTransReqQR'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.PaymentQrCode.PVCBInfo');
COMMIT;