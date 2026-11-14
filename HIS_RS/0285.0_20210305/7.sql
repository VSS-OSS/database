UPDATE HIS_EINVOICE_TYPE SET
DESCRIPTION = '<Địa chỉ Webservice>|<Tài khoản>|<Mật khẩu>|<Convert>|<Bệnh viện>' || CHR(13) || CHR(10) || 
'Convert: Mặc định là 0. 0 – Không cần convert từ TCVN3 sang Unicode. 1- Cần convert từ TCVN3 sang Unicode.'|| CHR(13) || CHR(10) || 
'Bệnh viện: Mặc định là 0.0 - Bệnh viện khác với XML chung 1- Vnpt Bạch Mai với cấu trúc XML riêng.'|| CHR(13) || CHR(10) || 
'VD: https://bvdkeakaradmindemo.vnpt-invoice.com.vn|bvdkeakarservice|123456aA@'
WHERE EINVOICE_TYPE_CODE = '03';

commit;