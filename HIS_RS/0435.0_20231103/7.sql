INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.TransactionList.ElectronicBill.ExportOption', '',
'Tùy chọn cho phép xuất hóa đơn điên tử'|| CHR(13) || CHR(10) ||
'- 1: Chỉ cho phép xuất hóa đơn do tài khoản đăng nhập là tài khoản thu tiền' || CHR(13) || CHR(10) ||
'- Khác 1: Luôn cho phép xuất hóa đơn điện tử', '01073',  'HIS.Desktop.Plugins.TransactionList'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.TransactionList.ElectronicBill.ExportOption');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.SurgServiceReqExecute.RequiredIcdCmOption', '', 
'Bắt buộc nhập "CĐ ICD9-CM chính" ở màn hình phẫu thuật thủ thuật'|| CHR(13) || CHR(10) ||
'- 1: Luôn bắt buộc nhập "CĐ ICD9-CM chính"' || CHR(13) || CHR(10) ||
'- Khác 1: Không bắt buộc nhập "CĐ ICD9-CM chính"', '01074',  'HIS.Desktop.Plugins.SurgServiceReqExecute'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.SurgServiceReqExecute.RequiredIcdCmOption');