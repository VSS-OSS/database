INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.TransactionBill.AutoCreateDepositTransaction', '', 
'Cấu hình hệ thống tự động tạo thêm giao dịch tạm ứng khi thanh toán ra viện hay không'|| CHR(13) || CHR(10) || 
'Giá trị 1: Tự động tạo'|| CHR(13) || CHR(10) || ' Khác 1: không tự đông', '01102',  'HIS.Desktop.Plugins.TransactionBill'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.TransactionBill.AutoCreateDepositTransaction');