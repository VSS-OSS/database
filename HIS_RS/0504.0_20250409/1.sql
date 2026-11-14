UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình loại hóa đơn được điện tử hiển thị khi lưu ký. Cấu hình chỉ áp dụng cho hóa đơn điện tử VIETTEL'|| CHR(13) || CHR(10) ||
'1: Hóa đơn bản thể hiện (chỉ hỗ trợ với hóa đơn điện tử Viettel, VNPT, CYBERBILL)' || CHR(13) || CHR(10) ||
'Khác 1: Hóa đơn bản chuyển đổi.'
WHERE KEY = 'HIS.Desktop.Plugins.TransactionBill.ElectronicBill.AutoPrintType';
COMMIT;
