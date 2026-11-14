UPDATE "SDA_RS"."SDA_CONFIG_APP" SET DESCRIPTION = 'Cấu hình chế độ tối ưu giải phóng bộ nhớ phần mềm.'|| CHR(13) || CHR(10) ||
'- 1: Ghi log action, đồng thời gọi hàm xử lý giải phóng bộ nhớ lớn của HIS với các máy có phiên bản windows cao hơn windows 7(8,10,..)' || CHR(13) || CHR(10) ||
'- 2: Ghi log action, đồng thời gọi hàm xử lý giải phóng bộ nhớ lớn của HIS không phân biệt phiên bản windows gì' || CHR(13) || CHR(10) ||
'- Giá trị khác: Ghi log action, không gọi hàm xử lý giải phóng bộ nhớ lớn của HIS', DEFAULT_VALUE = '1' WHERE KEY = 'HIS.Desktop.DisposeAfterProcessAndClose';

commit;