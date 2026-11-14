WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.DESKTOP.LIBRARY.ELECTRONIC_BILL.CONFIG.BKAV', null, 
('Cấu hình hệ thống hóa đơn điện tử BKAV:' || CHR(13) || CHR(10) ||
'<Địa chỉ Webservice>|<Địa chỉ trang hóa đơn>' || CHR(13) || CHR(10) ||
'VD: https://wsdemo.ehoadon.vn/WSPublicEHoaDon.asmx|https://wsdemo.ehoadon.vn/')
, null);

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.DESKTOP.LIBRARY.ELECTRONIC_BILL.CONFIG.VNPT', null, 
('Cấu hình hệ thống hóa đơn điện tử VNPT: ' || CHR(13) || CHR(10) ||
'<Địa chỉ Webservice>|<Tài khoản>|<Mật khẩu>' || CHR(13) || CHR(10) ||
'VD: https://bvdkeakaradmindemo.vnpt-invoice.com.vn|bvdkeakarservice|123456aA@')
, null);

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.DESKTOP.LIBRARY.ELECTRONIC_BILL.CONFIG.VIETEL', null, 
('Cấu hình hệ thống hóa đơn điện tử VIETEL:' || CHR(13) || CHR(10) ||
'<Địa chỉ webservice>' || CHR(13) || CHR(10) ||
'VD: https://demo-sinvoice.viettel.vn:8443')
, null);

COMMIT;