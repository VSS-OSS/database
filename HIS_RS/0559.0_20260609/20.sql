UPDATE HIS_CONFIG
SET DESCRIPTION =
    'Cấu hình tùy chọn cảnh báo hoặc chặn trong trường hợp xử lý dịch vụ CLS mà chưa nhập thông tin máy.' || CHR(13) || CHR(10) ||
    '1: Cảnh báo.' || CHR(13) || CHR(10) ||
    '2: Chặn không cho phép lưu.' || CHR(13) || CHR(10) ||
    '3: Chỉ cảnh báo với dịch vụ có đối tượng thanh toán là BHYT.' || CHR(13) || CHR(10) ||
    '4: Chặn không cho phép lưu với dịch vụ có đối tượng thanh toán là BHYT.' || CHR(13) || CHR(10) ||
    '5: Chỉ cảnh báo đối với dịch vụ đã được cấu hình Dịch vụ - Máy.' || CHR(13) || CHR(10) ||
    '6: Chặn không cho phép lưu với dịch vụ đã được cấu hình Dịch vụ - Máy.' || CHR(13) || CHR(10) ||
    '7: Chỉ cảnh báo đối với dịch vụ có đối tượng thanh toán là BHYT và đã được cấu hình Dịch vụ - Máy.' || CHR(13) || CHR(10) ||
    '8: Chặn không cho phép lưu đối với dịch vụ có đối tượng thanh toán là BHYT và đã được cấu hình Dịch vụ - Máy.' || CHR(13) || CHR(10) ||
    'Khác 1, 2, 3, 4, 5, 6, 7, 8 hoặc để trống: Không cảnh báo hoặc chặn.'
WHERE KEY = 'HIS.Desktop.Plugins.ServiceExecute.SubclinicalMachineOption';

COMMIT;