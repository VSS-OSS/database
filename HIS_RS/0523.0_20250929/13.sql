UPDATE HIS_CONFIG
SET DESCRIPTION =
    'Cấu hình khai báo thông tin kết nối hệ thống PACS bằng API.' || CHR(13) || CHR(10) ||
    'Các giá trị khai báo theo thứ tự <Tên phần mềm>|<Api gửi chỉ định>|<Api hủy chỉ định>|<Api cập nhật bệnh nhân>|<Api cập nhật kết quả>|<tài khoản>|<mật khẩu>|<gửi thông tin đăng nhập>' || CHR(13) || CHR(10) ||
    '<gửi thông tin đăng nhập>: Giá trị 1 sẽ bổ sung thông tin tài khoản, mật khẩu gửi vào các api' || CHR(13) || CHR(10) ||
    'Ví dụ: VRPACS|services/hl7/2.7/omi|services/hl7/2.7/omi|services/hl7/2.7/adt|services/hl7/2.7/oru'
WHERE KEY = 'MOS.PACS.API_INFORMATION';
COMMIT;

