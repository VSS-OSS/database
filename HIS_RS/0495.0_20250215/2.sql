UPDATE HIS_CONFIG
  SET DESCRIPTION = 'Khai báo các tham số phục vụ tạo mã QR thanh toán do BIDV cung cấp. Các tham số phân cách nhau bởi dấu , theo định dạng sau:'|| CHR(13) || CHR(10) ||
'{"PayLoad":"mã phiên bản(01)",'|| CHR(13) || CHR(10) ||
' "PointOTMethod": "phương thức khởi tạo(12)",'|| CHR(13) || CHR(10) ||
' "Guid":"Mã định danh ngân hàng BIDV(970488)",'|| CHR(13) || CHR(10) ||
' "MerchantCode":"Mã merchant(123321124)",'|| CHR(13) || CHR(10) ||
' "MCC":"Merchant category code(7041)",'|| CHR(13) || CHR(10) ||
' "MerchantName":"Tên merchant",'|| CHR(13) || CHR(10) ||
' "MerchantCity":"mã thành phố (HANOI)",'|| CHR(13) || CHR(10) ||
' "Ccy":"mã tiền tệ (704)",'|| CHR(13) || CHR(10) ||
' "CountryCode":"Mã code quốc gia (VN)",'|| CHR(13) || CHR(10) ||
' "TerminalLabel":"BV198",'|| CHR(13) || CHR(10) ||
' "StoreLabel":"BENH VIEN 198",'|| CHR(13) || CHR(10) ||
' "PostalCode":"Mã bưu chính của thành phố(10000)",'|| CHR(13) || CHR(10) ||
' "Channel":"Giá trị truyền vào api lúc gọi api genQR",'|| CHR(13) || CHR(10) ||
' "GenQrMethod":"Hình thưc genQR. OPEN_API: HIS gọi api của BIDV để gen QR. LOCAL hoặc rỗng: HIS tự gen QR theo chuẩn QRCode"}'|| CHR(13) || CHR(10) ||
'VD:'|| CHR(13) || CHR(10) ||
'{"PayLoad":"01",'|| CHR(13) || CHR(10) ||
' "PointOTMethod":"12",'|| CHR(13) || CHR(10) ||
' "Guid":"970488",'|| CHR(13) || CHR(10) ||
' "MerchantCode":"123321124",'|| CHR(13) || CHR(10) ||
' "MCC":"7041",'|| CHR(13) || CHR(10) ||
' "MerchantName":"Trung tam the test",'|| CHR(13) || CHR(10) ||
' "MerchantCity":"HANOI",'|| CHR(13) || CHR(10) ||
' "Ccy":"704",'|| CHR(13) || CHR(10) ||
' "CountryCode":"VN",'|| CHR(13) || CHR(10) ||
' "TerminalLabel":"BV198",'|| CHR(13) || CHR(10) ||
' "StoreLabel":"BENH VIEN 198",'|| CHR(13) || CHR(10) ||
' "PostalCode":"10000",'|| CHR(13) || CHR(10) ||
' "Channel":"BACHMAI_VIETQR",'|| CHR(13) || CHR(10) ||
' "GenQrMethod":"LOCAL"}'
WHERE KEY = 'HIS.Desktop.Plugins.PaymentQrCode.BIDVInfo';
COMMIT;