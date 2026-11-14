update his_config set 
description = 'Key cấu hình chọn kiểu xử lý load ảnh.1: Sử dụng kết nối PACS nội bộ.2: Sử dụng kết nối PACS của Sency. 3: Sử dụng kết nối PACS của Carestream' || CHR(13) || CHR(10) ||
'khác: sử dụng kết nối camera'
where key = 'HIS.Desktop.Plugins.ServiceExecute.OptionImage';
commit;