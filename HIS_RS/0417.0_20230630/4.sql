UPDATE HIS_CONFIG SET DESCRIPTION = '- VNPT: VNPT|Username|pass|Pattern|Serial|Convert|<Bệnh viện>|<Hàm hủy HĐ>|<Phiên bản>'|| CHR(13) || CHR(10) ||
'   + Username/pass: Tài khoản được cấp phát cho khách hàng để gọi service.'|| CHR(13) || CHR(10) ||
'   + convert: Mặc định là 0, 0 – Không cần convert từ TCVN3 sang Unicode. 1- Cần convert từ TCVN3 sang Unicode'|| CHR(13) || CHR(10) ||
'   + Bệnh viện: 0- XML chung và tải HĐ downloadInvPDFFkeyNoPay; 1- Vnpt Bạch Mai XML riêng. 2-XML chung và tải HĐ ConvertForStoreFkey'|| CHR(13) || CHR(10) ||
'   + Hàm hủy HĐ: 1- Dùng hàm CancelInvNoPay để hủy HĐ; 0- Dùng hàm DeleteInvFkey để hủy HĐ.'|| CHR(13) || CHR(10) ||
'   + Phiên bản: 1 hoặc không điền để phát hành hóa đơn theo thông tin cũ. 2 - để phát hành hóa đơn theo TT78'|| CHR(13) || CHR(10) ||
'- VIETSENS: VIETSENS|Địa chỉ service|Tài khoản|Mật khẩu'|| CHR(13) || CHR(10) ||
'- BKAV: BKAV|PartnerGUID|PartnerToken|Mode -- Thông tin do bên BKAV cung cấp'|| CHR(13) || CHR(10) ||
'- VIETTEL: VIETEL|Địa chỉ webservice|<Phiên bản>'|| CHR(13) || CHR(10) ||
'   + Phiên bản: 1 hoặc không điền để phát hành hóa đơn theo thông tin cũ. 2 - để phát hành hóa đơn theo kiến trúc mới(địa chỉ mới)'|| CHR(13) || CHR(10) ||
'- Bộ công thương: MOIT|Địa chỉ Web|Convert|Phiên bản'|| CHR(13) || CHR(10) ||
'   + Phiên bản: 1 hoặc không khai báo để gọi api phát hành hóa đơn cữ. 2 để phát hành hóa đơn theo api TT 78'|| CHR(13) || CHR(10) ||
'- SoftDream: SODR|Địa chỉ web'|| CHR(13) || CHR(10) ||
'- MISA: MISA|Địa chỉ web|AppId|địa chỉ server ký số|mã pin chữ ký|ký tự động'|| CHR(13) || CHR(10) ||
'- SafeCert: SAFECERT|Địa chỉ phát hành|keyTrans – – Địa chỉ phát hành: Cho phép khai báo key thay thế giá trị tương ứng'|| CHR(13) || CHR(10) ||
'   + <#USER;>: Tài khoản của thu ngân phát hành hóa đơn theo cấu hình tài khoản.'|| CHR(13) || CHR(10) ||
'   + <#PASS;>: Mật khẩu của thu ngân phát hành hóa đơn theo cấu hình tài khoản.'|| CHR(13) || CHR(10) ||
'   + <#TAX_CODE;>: Mã số thuế của chi nhánh phát hành hóa đơn theo thông tin chi nhánh.'|| CHR(13) || CHR(10) ||
'- Bạch mai: BACH_MAI|Địa chỉ web|Phiên bản -- phiên bản Giá trị 1 là phát hành theo api cũ. Giá trị 2 là phát hành theo api hóa đơn mới TT78'
Where  KEY = 'HIS.DESKTOP.LIBRARY.ELECTRONIC_BILL.CONFIG';