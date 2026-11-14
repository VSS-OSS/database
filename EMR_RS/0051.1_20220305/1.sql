INSERT INTO EMR_CONFIG (KEY,DEFAULT_VALUE, DESCRIPTION) VALUES ('EMR.EMR_SIGN.PATIENT_SIGN.OPTION', 0,
'Cấu hình tùy chọn ký điện tử hay ký số với loại ký bệnh nhân.' || CHR(13) || CHR(10) ||
'1: luôn ký điện tử, không quan tâm được cấp phát CTS hay không' || CHR(13) || CHR(10) ||
'2: chỉ ký điện tử khi thẻ kcb của bệnh nhân chưa được cấp phát chứng thư số.' || CHR(13) || CHR(10) ||
'Mặc định chạy với cấu hình giá trị 2 khi không có cấu hình hoặc cấu hình không đặt giá trị');
commit;