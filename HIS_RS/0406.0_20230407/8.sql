UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình tùy chọn cảnh báo hoặc chặn trong trường hợp xử lý dịch vụ CLS mà chưa nhập thông tin máy:'|| CHR(13) || CHR(10) ||
'- 1: Cảnh báo' || CHR(13) || CHR(10) ||
'- 2: Chặn không cho phép lưu'|| CHR(13) || CHR(10) ||
'- 3: Chỉ cảnh báo với dịch vụ có đối tượng thanh toán là BHYT'|| CHR(13) || CHR(10) ||
'- 4: Chặn không cho phép lưu với dịch vụ có đối tượng thanh toán là BHYT'
WHERE KEY = 'HIS.Desktop.Plugins.ServiceExecute.SubclinicalMachineOption';

commit;