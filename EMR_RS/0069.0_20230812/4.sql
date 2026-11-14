INSERT INTO EMR_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES ('EMR.EMR_SIGNER.AUTO_UPDATE_SIGN_IMAGE','',
'Cấu hình hệ thống tự động cập nhật ảnh chữ ký từ hệ thống chứng thư (chỉ hỗ trợ trong trường hợp sử dụng HSM EasySign v5.0 của SoftDream):' || CHR(13) || CHR(10) ||
'- Giá trị 1: Tự động.' || CHR(13) || CHR(10) ||
'- Khác 1: Không tự động.',null);
commit;