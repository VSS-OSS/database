update his_config set description = 'Các tùy chọn sinh số ra viện.'|| CHR(13) || CHR(10) || 
'- 1: Số ra viện có dạng XXXXXX/YY, trong đó X là số tự tăng, Y là 2 số cuối của năm.'|| CHR(13) || CHR(10) || 
'- 2: Số ra viện có dạng TT/XXXXXX/YY, trong đó, T là mã diện điều trị X là số tự tăng, Y là 2 số cuối của năm.'|| CHR(13) || CHR(10) ||
'- 3: Số ra viện có dạng YYT-XXXXXX, trong đó, T là mã Khoa kết thúc X là số tự tăng, Y là 2 số cuối của năm.'
where key = 'MOS.HIS_TREATMENT.END_CODE_OPTION';

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) 
VALUES ('HIS.Desktop.Plugins.TransactionBill.ElectronicBill.AutoPrintType','',
'Cấu hình loại hóa đơn được điện tử hiển thị khi lưu ký. Cấu hình chỉ áp dụng cho hóa đơn điện tử VIETTEL'|| CHR(13) || CHR(10) ||
'- 1: Hóa đơn bản thể hiện (chỉ hỗ trợ với hóa đơn điện tử Viettel)' || CHR(13) || CHR(10) ||
'- Khác 1: Hóa đơn bản chuyển đổi.',
'HIS.Desktop.Plugins.TransactionBill,HIS.Desktop.Plugins.TransactionBillTwoInOne');

commit;