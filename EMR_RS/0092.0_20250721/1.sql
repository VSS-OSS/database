INSERT INTO EMR_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) 
SELECT 'EMR.EMR_BUSINESS.SHOW_ALL_TEMPLATES', '', 
'Hiển thị tất cả các mẫu thiết lập ký nếu không chọn khoa phòng trong nghiệp vụ ký hay không?'|| CHR(13) || CHR(10) ||
'1 chỉ hiển thị các mẫu thiết lập ký là tài khoản đăng nhập' || CHR(13) || CHR(10) ||
'Khác 1 Hiển thị tất cả các mẫu thiết lập ký', ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM EMR_CONFIG WHERE KEY = 'EMR.EMR_BUSINESS.SHOW_ALL_TEMPLATES');
commit;