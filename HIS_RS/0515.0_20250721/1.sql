INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.SurgServiceReqExecute.RequiredMachineOption', '', 
'Cấu hình tùy chọn cảnh báo hoặc chặn trong trường hợp xử lý phẫu thuật thủ thuật mà chưa nhập thông tin máy:'|| CHR(13) || CHR(10) ||
'- 1: Cảnh báo' || CHR(13) || CHR(10) ||
'- 2: Chặn không cho phép lưu' || CHR(13) || CHR(10) ||
'- 3: Chỉ cảnh báo với dịch vụ có đối tượng thanh toán là BHYT' || CHR(13) || CHR(10) ||
'- 4: Chặn không cho phép lưu với dịch vụ có đối tượng thanh toán là BHYT' || CHR(13) || CHR(10) ||
'Khác 1, 2, 3, 4 không cảnh báo hoặc chặn', '01177',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.SurgServiceReqExecute.RequiredMachineOption');
COMMIT;