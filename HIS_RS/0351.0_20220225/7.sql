UPDATE HIS_EINVOICE_TYPE SET DESCRIPTION = '<Địa chỉ Webservice>|<Tài khoản>|<Mật khẩu>|<Convert>|<Bệnh viện>|<Hàm hủy HĐ>|<Phiên bản>' || CHR(13) || CHR(10) ||
'Convert: convert từ TCVN3 sang Unicode. 0- Không convert 1- Convert.' || CHR(13) || CHR(10) ||
'Bệnh viện: 0- XML chung và tải HĐ downloadInvPDFFkeyNoPay; 1- Vnpt Bạch Mai XML riêng. 2-XML chung và tải HĐ ConvertForStoreFkey' || CHR(13) || CHR(10) ||
'Hàm hủy HĐ: 1- Dùng hàm CancelInvNoPay để hủy HĐ; 0- Dùng hàm DeleteInvFkey để hủy HĐ.' || CHR(13) || CHR(10) ||
'Phiên bản: 1 hoặc không điền để phát hành hóa đơn theo thông tin cũ. 2 - để phát hành hóa đơn theo TT78' || CHR(13) || CHR(10) ||
'VD: https://vnpt-invoice.com.vn|service|123456aA@|0|0|0'
WHERE ID = 3;
COMMIT;