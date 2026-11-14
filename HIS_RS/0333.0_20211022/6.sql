
UPDATE HIS_CONFIG SET 
DESCRIPTION = 'Cấu hình hệ thống khai báo thông tin kết nối đến api tạo mã QR thanh toán. Cấu hình khai báo các tham số do đối tác cung cấp phân cách nhau bởi dấu |'  || CHR(13) || CHR(10) ||
'<Hệ thống>|<Địa chỉ kết nối>|<Mã Merchant - merchantId>|<Tên viêt tắt của Merchant - merchantName>|<merchantGuid - 970488>|<Mã Vùng - countryCode - VN>|<Tên điểm thu - storeLable>|<Mã điểm thu - terminalLable>|<Mã tỉnh, thành phố - merchantCity - HANOI>|<mã tiền tệ - ccy - 704>|<merchantCateloryCode - 8062>|<Mã bưu chính quốc gia - postalCode - 10000>' || CHR(13) || CHR(10) ||
'BIDV|https://qrcode.gdk.com.vn|BIDVCARD011|BIDV CARD 011|970488|VN|BV DA LIEU|T2127777|HANOI|704|8062|10000'
WHERE KEY = 'HIS.Desktop.Plugins.Bordereau.QRCode.ConnectInfo';

commit;