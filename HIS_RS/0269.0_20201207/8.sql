WHENEVER SQLERROR EXIT FAILURE

UPDATE HIS_CONFIG SET
DESCRIPTION = '- VNPT: VNPT|Username|pass|Pattern|Serial|Convert|ServiceTypeTest' || CHR(13) || CHR(10) ||
'+ Username/pass: Tài khoản được cấp phát cho khách hàng để gọi service.' || CHR(13) || CHR(10) ||
'+ convert: Mặc định là 0, 0 – Không cần convert từ TCVN3 sang Unicode. 1- Cần convert từ TCVN3 sang Unicode' || CHR(13) || CHR(10) ||
'+ ServiceTypeTest : 1- Trỏ đến service test' || CHR(13) || CHR(10) ||
'- VIETSENS: VIETSENS|Địa chỉ service|Tài khoản|Mật khẩu' || CHR(13) || CHR(10) ||
'- BKAV: BKAV|PartnerGUID|PartnerToken|Mode -- Thông tin do bên BKAV cung cấp' || CHR(13) || CHR(10) ||
'- VIETTEL: VIETEL|Địa chỉ webservice' || CHR(13) || CHR(10) ||
'- Bộ công thương: MOIT|Địa chỉ Web|Convert' || CHR(13) || CHR(10) ||
'- SoftDream: SODR|Địa chỉ web' || CHR(13) || CHR(10) ||
'- MISA: MISA|Địa chỉ web|AppId|địa chỉ server ký số|mã pin chữ ký|ký tự động' || CHR(13) || CHR(10) ||
'- SafeCert: SAFECERT|Địa chỉ web|sKey|keyTrans -- thông tin sKey và keyTrans do bên SafeCert cung cấp'
WHERE
KEY ='HIS.DESKTOP.LIBRARY.ELECTRONIC_BILL.CONFIG';

COMMIT;