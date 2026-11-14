INSERT INTO EMR_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES ('EMR.EMR_SIGN.SIGNING_OPTION','1','Cấu hình tùy chọn các chế độ ký trên hệ thống' || CHR(13) || CHR(10) ||
'1: Chỉ cho phép ký số sử dụng chứng thư số (HSM, Usb Token hoặc Sim CA)' || CHR(13) || CHR(10) ||
'2: Cho phép ký số đối với các tài khoản đã được cấp chứng thư số (HSM, Usb Token hoặc Sim CA) và cả chữ ký điện tử đối với các tài khoản không có chứng thư số nhưng có ảnh chữ ký',null);

COMMIT;
