update his_config set description = 'Tùy chọn nhập thông tin xử lý CLS. ' || CHR(13) || CHR(10) || 
'1: Cho phép nhập.' || CHR(13) || CHR(10) ||
'Khác 1: Chỉ cho phép nhập với các dịch vụ có nhóm PTTT và bắt buộc nhập kíp thực hiện.' 
where key = 'HIS.Desktop.Plugins.ServiceExecute.SubclinicalProcessingInformationOption';