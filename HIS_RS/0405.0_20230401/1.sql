INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.PaymentQrCode.VietinbankInfo', '', 
'Khai báo các tham số phục vụ tạo mã QR thanh toán do Vietinbank cung cấp. Các tham số phân cách nhau bởi dấu , theo định dạng sau:'|| CHR(13) || CHR(10) ||
'{"payLoad":"mã phiên bản(01)", "pointOTMethod":  phương thức khởi tạo(12)", "masterMerchant":"Mã VTB(970489)", "merchantCode":"Mã merchant(2900621130)", "merchantCC":" Mã nghành nghề(8062)", "merchantName":" Tên merchant", "merchantCity":"mã thành phố (NGHEAN)", "ccy":"mã tiền tệ (704)", "CounttryCode":" Mã code quốc gia (VN)", "terminalId":" 0134", "storeID":" 4BCH", "expDate":" Thời gian tạo barcode + số phút(10)"}' || CHR(13) || CHR(10) ||
'Vd: {"payLoad":"01", "pointOTMethod":"12", "masterMerchant":"970489", "merchantCode":"2900621130", "merchantCC":"8062", "merchantName":"BVDK TINH NGHE AN", "merchantCity":“NGHEAN”, "ccy":"704", "CounttryCode":"VN", "terminalId":"0134", "storeID":"4BCH", "expDate":"10"}', '01040',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.PaymentQrCode.VietinbankInfo');

UPDATE HIS_CONFIG SET KEY = 'HIS.Desktop.Plugins.PaymentQrCode.BIDVInfo' where KEY = 'HIS.Desktop.Plugins.Bordereau.QRCode.ConnectInfo';

UPDATE HIS_CONFIG SET KEY = 'MOS.HIS_TRAN_REQ.AUTO_CREATE.OPTION', 
DESCRIPTION = 'Mô tả: Tùy chọn tạo yêu cầu thanh toán' || CHR(13) || CHR(10) ||
'- 1: Khi thêm/sửa/xóa chỉ định dịch vụ khám, cận lâm sàng (với đối tượng thanh toán khác BHYT và diện điều trị là Khám),yêu cầu tạm ứng (Với bệnh nhân điều trị) và kết thúc điều trị nếu bệnh nhân còn nợ viện phí'|| CHR(13) || CHR(10) ||
'- Khác 1: Không tạo yêu cầu thanh toán'
where KEY = 'HIS.Desktop.Plugins.Library.Bordereau.CreateQRCodeBill';
