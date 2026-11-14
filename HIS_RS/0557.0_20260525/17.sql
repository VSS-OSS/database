INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.PaymentQrCode.VPBInfo', '', 
'Cấu hình QR của ngân hàng VPBank '|| CHR(13) || CHR(10) ||
'{"type":"Loại QR 11: static, 12: dynamic","terminalId":"Mã thiết bị đầu cuối: VD Q1760002 - TID","standard":"Quy định chuẩn QR sẽ tạo VISA, UNIONPAY,VIETQR, JCB, MASTERCARD) - ["VIETQR"]","purpose":"Mục đích giao dịch","taxCode":"Mã số thuế","languagePreference":"Ngôn ngữ ưu tiên: VN","merchantName":"Tên đơn vị chấp nhận thanh toán - MID"}', 
'01294',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.PaymentQrCode.VPBInfo');
COMMIT;