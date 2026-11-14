INSERT INTO EMR_CONFIG (KEY,DEFAULT_VALUE, DESCRIPTION) VALUES ('EMR.EMR_SIGN.SIGN_DESCRIPTION_INFO.OPTION', 2,
'Cấu hình tùy chọn cho tính năng ký và ghi chú.' || CHR(13) || CHR(10) ||
'1: Ký và ghi chú theo giao diện cũ(có nút ký và ghi chú, có nội dung ghi chú trong thông tin chữ ký)' || CHR(13) || CHR(10) ||
'2: Ký và ghi chú theo giao diện mới(bỏ nút ký và ghi chú, bỏ nội dung ghi chú trong thông tin chữ ký, giao diện nhập ghi chú mới).' || CHR(13) || CHR(10) ||
'Mặc định chạy với cấu hình giá trị 2 khi không có cấu hình hoặc cấu hình không đặt giá trị');
commit;