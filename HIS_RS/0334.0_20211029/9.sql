INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.TransactionBill.AttachAssignPrintWarningOption', '0', 
'Cấu hình cảnh báo bệnh nhân có phiếu in cần thu khi thanh toán' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 0: Không cảnh báo' || CHR(13) || CHR(10) ||
'- 1: Cảnh báo trong trường bệnh nhân diện điều trị "Khám" và có tồn tại các phiếu cam đoan các phiếu cam đoan, bảng kiểm được in kèm khi in phiếu chỉ định dịch vụ'
, 'HIS.Desktop.Plugins.TransactionBill');
COMMIT;