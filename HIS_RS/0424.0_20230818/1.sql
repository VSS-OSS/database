UPDATE HIS_CONFIG
  SET DESCRIPTION = 'Có bổ sung thông tin thuế khi tạo hóa đơn điện tử viettel hay không' || CHR(13) || CHR(10) ||
  '- 1: Bổ sung thông tin thuế theo thông tin chi tiết thanh toán' || CHR(13) || CHR(10) ||
  '- 2: Không hiển thị thông tin thuế("TaxBreakdown":[],  "totalTaxAmount": null, "taxPercentage": null)' || CHR(13) || CHR(10) ||
  '- Khác: Thông tin thuế để giá trị rỗng ("TaxBreakdown":[])'
  WHERE KEY = 'HIS.Desktop.Plugins.Library.ElectronicBill.Viettel.TaxBreakdown';
  