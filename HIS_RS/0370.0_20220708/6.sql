INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) 
VALUES ('HIS.Desktop.Plugins.Transaction.ElectronicBill.Cancel_Option','',
'Tùy chọn phân quyền hủy giao dịch đã xuất hóa đơn điện tử.'|| CHR(13) || CHR(10) ||
'- 1: Cho phép hủy theo phần quyền nút “HIS000040”.' || CHR(13) || CHR(10) ||
'- 0: Không cho phép' ,
'HIS.Desktop.Plugins.TransactionList');

update his_config set 
description =  
'Có hiển thị cảnh báo hồ sơ điều trị cũ còn nợ viện phí hay không'|| CHR(13) || CHR(10) || 
'- 1: Hiển thị cảnh báo'|| CHR(13) || CHR(10) ||
'- 2: Hiển thị chặn đối với hồ sơ BHYT còn nợ viện phí'|| CHR(13) || CHR(10) ||
'- 3: Chặn tiếp đón khám (và không phải là cấp cứu) nếu hồ sơ cũ còn nợ viện phí.'|| CHR(13) || CHR(10) ||
'- 0 hoặc không khai báo: Không hiển thị cảnh báo'
where key = 'MOS.HIS_TREATMENT.CHECK_PREVIOUS_DEBT_OPTION';

commit;