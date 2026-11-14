INSERT INTO EMR_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES ('EMR.EMR_SIGN.USING_USBTOKENDEVICE.OPTION','','Tùy chọn ký với chế độ ký USB token:' || CHR(13) || CHR(10) ||
'1 - Ký usb token sử dụng service(khắc phục lỗi sau khi ký bị mất menu chuột phải trên phần mềm).' || CHR(13) || CHR(10) ||
'Khác 1 - Ký usb token trực tiếp trên HIS.',null);
commit;