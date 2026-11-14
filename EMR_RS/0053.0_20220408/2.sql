INSERT INTO EMR_CONFIG (KEY,DEFAULT_VALUE, DESCRIPTION) VALUES ('EMR.EMR_SIGN.SIGN_BOARD.OPTION', 1,
'Cấu hình tùy chọn sử dụng thư viện ký có tính năng ký bằng bảng ký hay không.' || CHR(13) || CHR(10) ||
'1: Ký không sử dụng tính năng bảng ký' || CHR(13) || CHR(10) ||
'2: Ký có sử dụng tính năng bảng ký.' || CHR(13) || CHR(10) ||
'Mặc định chạy với cấu hình giá trị 1 khi không có cấu hình hoặc cấu hình không đặt giá trị');
commit;