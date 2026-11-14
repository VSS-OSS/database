INSERT INTO EMR_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS)
SELECT 'EMR.HSM.CMC.INTEGRATE_OPTION', '0',
'Cấu hình hệ thống ký số khi nhà cung cấp chữ ký số là CMC (EMR.HSM.INTEGRATE_OPTION = 9), áp dụng cho ký số của bác sĩ, ký số của bệnh nhân và chức năng Cấp chứng thư số cho bệnh nhân:' || CHR(13) || CHR(10) ||
'0 hoặc để trống: dùng hệ thống 2ID (mặc định)' || CHR(13) || CHR(10) ||
'1: dùng hệ thống CMC (CSign/HubCA), chức năng Cấp chứng thư số mở màn hình lấy ảnh 2 mặt CCCD, ảnh khuôn mặt và chữ ký tay của bệnh nhân' || CHR(13) || CHR(10) ||
'Lưu ý: trước khi đặt 1 phải khai báo thông tin kết nối CMC trong Web.config trên server (nhóm khóa Inventec.Sign.Cmcca.Cmc...); sau khi đổi giá trị cần tải lại cấu hình trên server và mở lại phần mềm trên máy trạm',''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM EMR_CONFIG WHERE KEY = 'EMR.HSM.CMC.INTEGRATE_OPTION');
COMMIT;