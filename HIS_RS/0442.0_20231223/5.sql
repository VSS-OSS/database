INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.RegisterExamKiosk.IdentityNumberOption', '', 
'Tùy chọn tiếp đón sử dụng thẻ căn cước công dân:'|| CHR(13) || CHR(10) ||
'- 1: Cho phép người dùng nhập số thẻ hoặc quẹt mã QR của thẻ để tiếp đón' || CHR(13) || CHR(10) ||
'- 2: Chỉ cho phép tiếp đón sử dụng thẻ CCCD đã được xác thực thông qua tính năng xác thực (tích hợp giải pháp xác thực QTS) của hệ thống', '01081',  'HIS.Desktop.Plugins.RegisterExamKiosk'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.RegisterExamKiosk.IdentityNumberOption');

UPDATE HIS_CONFIG SET DEFAULT_VALUE = '1' WHERE KEY = 'HIS.Desktop.Plugins.RegisterExamKiosk.IdentityNumberOption';