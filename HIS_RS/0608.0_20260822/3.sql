INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.PaymentQrCode.TCBInfo', '',
'Cấu hình thông tin merchant Techcombank QR247 (QR động). Khai báo dạng JSON.' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'MerchantCode: Mã merchant, tối đa 50 ký tự.' || CHR(13) || CHR(10) ||
'MerchantId: Mã MID (mã cửa hàng) của merchant, tối đa 50 ký tự.' || CHR(13) || CHR(10) ||
'TerminalId: Mã TID (mã quầy thanh toán), tối đa 50 ký tự. Phải đúng bộ MerchantCode x MID.' || CHR(13) || CHR(10) ||
'ServiceCode: Loại dịch vụ. Bỏ trống hệ thống dùng TQR (QR động gắn với 1 đơn hàng).' || CHR(13) || CHR(10) ||
'OrderDuration: Thời gian hiệu lực mã QR, đơn vị PHÚT, giá trị nguyên >= 1.' || CHR(13) || CHR(10) ||
'   Bỏ trống hoặc sai định dạng thì HIS dùng mặc định 30 phút.' || CHR(13) || CHR(10) ||
'Source: Nguồn tiền, giá trị TCB hoặc VINID. Thường để trống.' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'{"MerchantCode":"MC_BENHVIEN_01","MerchantId":"M11688114110659","TerminalId":"T11688114143745","ServiceCode":"TQR","OrderDuration":"30","Source":""}',
'01384',
''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.PaymentQrCode.TCBInfo');

COMMIT;