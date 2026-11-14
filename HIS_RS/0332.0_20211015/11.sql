INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.Library.Bordereau.CreateQRCodeBill',null,'Cấu hình hệ thống có tích hợp mã QR thanh toán hay không' || CHR(13) || CHR(10) ||
'1: có'  || CHR(13) || CHR(10) ||
'Khác 1: Không','HIS.Desktop.Plugins.Bordereau');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.Bordereau.QRCode.ConnectInfo',null,'Cấu hình hệ thống khai báo thông tin kết nối đến api tạo mã QR thanh toán. Cấu hình khai báo các tham số do đối tác cung cấp phân cách nhau bởi dấu |'  || CHR(13) || CHR(10) ||
'<Hệ thống>|<Địa chỉ kết nối>|<Mã Merchant - merchantId>|<Tên viêt tắt của Merchant - merchantName>|<merchantGuid - 970488>|<Tên điểm thu - storeLable>|<Mã điểm thu - terminalLable>|<Mã tỉnh, thành phố - merchantCity - HANOI>|<mã tiền tệ - ccy - 704>|<merchantCateloryCode - 8062>|<Mã bưu chính quốc gia - postalCode - 10000>' || CHR(13) || CHR(10) ||
'BIDV|https://qrcode.gdk.com.vn|BIDVCARD011|BIDV CARD 011|970488|BV DA LIEU|T2127777|HANOI|704|8062|10000','HIS.Desktop.Plugins.Bordereau');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.Bordereau.QRCode.BillInfo',null,'Cấu hình thông phòng thu ngân, thu ngân, sổ hóa đơn.'  || CHR(13) || CHR(10) ||
'<Mã phòng thu ngân>|<tên đăng nhập> - <họ tên>|<Mã sổ biên lai/Hóa đơn>','HIS.Desktop.Plugins.Bordereau');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('MOS.HIS_TRANS_REQ.QR_CODE.SECRET_KEY',null,'Cấu hình khai báo thông tin mã hóa để kiểm tra dữ liệu thanh toán. Giá trị là chuỗi Json khai báo các chuỗi mã hóa ứng với từng viện.'  || CHR(13) || CHR(10) ||
'VD: [{"PROVIDER":"BIDV","SECRET_KEY":"kqopfli0gal1tw723gj6jlx6jlmzc20t"}]','HIS.Desktop.Plugins.Bordereau');
Commit;
