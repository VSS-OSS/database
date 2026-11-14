UPDATE HIS_CONFIG SET DESCRIPTION = 
'Cấu hình thể hiện thông tin VAT tại chi tiết thanh toán khi xuất hóa đơn điện tử cho giao dịch xuất bán'  || CHR(13) || CHR(10) ||
'- 1: Thông tin VAT là VAT nhập của thuốc/vật tư'  || CHR(13) || CHR(10) ||
'- 2: Thông tin VAT là 0%'  || CHR(13) || CHR(10) ||
'- 3: Thông tin VAT là Không chịu thuế' || CHR(13) || CHR(10) ||
'Khác 1, 2, 3: Thông tin VAT là VAT xuất của thuốc/vật tư'
where KEY = 'HIS.Desktop.Plugins.TransactionList.ElectronicBill.VatOption';