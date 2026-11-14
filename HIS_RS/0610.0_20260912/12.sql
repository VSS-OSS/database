INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.TransDepartment.CheckRequiredService', '', 
'Cho phép kiểm tra dịch vụ được khai báo nếu chưa hoàn thành hiện thị thông báo và chặn không cho chuyển khoa'|| CHR(13) || CHR(10) ||
'Giá trị: Chứa mã các loại dịch vụ, các mã cách nhau bởi dấu "|"', '01076', 'HIS.Desktop.Plugins.TransDepartment.CheckRequiredService'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.TransDepartment.CheckRequiredService');
COMMIT;