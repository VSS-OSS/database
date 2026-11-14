UPDATE EMR_CONFIG SET DESCRIPTION = 'Cấu hình hệ thống tự động cập nhật ảnh chữ ký từ hệ thống chứng thư (chỉ hỗ trợ trong trường hợp sử dụng HSM EasySign v5.0 của SoftDream):' || CHR(13) || CHR(10) ||
'- Giá trị 1: Tự động tải và lưu vào thông tin người ký.' || CHR(13) || CHR(10) ||
'- Giá trị 2: Tự động tải mỗi lần ký' || CHR(13) || CHR(10) ||
'- Khác 1: Không tự động.'
WHERE KEY = 'EMR.EMR_SIGNER.AUTO_UPDATE_SIGN_IMAGE';
COMMIT;