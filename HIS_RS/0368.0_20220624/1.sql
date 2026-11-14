INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) 
VALUES ('HIS.Desktop.Plugins.RegisterV2.IsRequiredToUpdateNewBhytCardInCaseOfExpiry','0',
'Bắt buộc cập nhật thông tin thẻ BHYT mới nhất khi tiếp đón thẻ BHYT hết hạn sử dụng'|| CHR(13) || CHR(10) ||
'- 1: Bắt buộc.' || CHR(13) || CHR(10) ||
'- Khác 1: Không bắt buộc',
'HIS.Desktop.Plugins.RegisterV2');

update his_config set 
description =  
'Các tùy chọn sinh số ra viện.'|| CHR(13) || CHR(10) ||
'- 1: Số ra viện có dạng XXXXXX/YY, trong đó X là số tự tăng, Y là 2 số cuối của năm.'|| CHR(13) || CHR(10) || 
'- 2: Số ra viện có dạng TT/XXXXXX/YY, trong đó, T là mã diện điều trị X là số tự tăng, Y là 2 số cuối của năm.'|| CHR(13) || CHR(10) ||
'- 3: Số ra viện có dạng YYTTKKDDXXXXXX. Trong đó, T là mã Khoa kết thúc X là số tự tăng, Y là 2 số cuối của năm, K là tiền tố sinh số ra viện(diện điều trị), D là tiền tố sinh số ra viện(loại ra viện),X là số tự tăng'
where key = 'MOS.HIS_TREATMENT.END_CODE_OPTION';

INSERT INTO HIS_CONFIG (KEY,DESCRIPTION,module_links) 
VALUES ('HIS.Desktop.Plugins.TransactionBill.ElectronicBill.AutoFill.BuyerOrganizationOption',
'Cấu hình tự động điền đơn vị khi không có thông tin'|| CHR(13) || CHR(10) ||
'- 1: Tự động điền đơn vị là tên bênh nhân.' || CHR(13) || CHR(10) ||
'- Khác 1: không tự động điền',
'HIS.Desktop.Plugins.TransactionBill');

commit;