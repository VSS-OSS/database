INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.CreateTransReqQR.ShowServiceByRoom', '', 
'Cấu hình hiển thị các dịch vụ theo phòng làm việc ' 
|| CHR(13) || CHR(10) || ' - Giá trị 1: Chỉ hiển thị dịch vụ do phòng làm việc xử lý hoặc chỉ định'
|| CHR(13) || CHR(10) || ' - Khác 1: Hiển thị tất cả dịch vụ của hồ sơ.', '01112',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.CreateTransReqQR.ShowServiceByRoom');