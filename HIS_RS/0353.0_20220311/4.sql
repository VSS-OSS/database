INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.Desktop.Plugins.Bordereau.CboPayTypeDefault','','','Mặc định Trạng thái TT trong chức năng bảng kê' || CHR(13) || CHR(10) || 
'-1: Tất cả' || CHR(13) || CHR(10) || 
'-2: Chưa tạm ứng dịch vụ' || CHR(13) || CHR(10) || 
'-3: Đã tạm ứng dịch vụ' || CHR(13) || CHR(10) || 
'-4: Chưa thanh toán' || CHR(13) || CHR(10) || 
'-5: Đã thanh toán' || CHR(13) || CHR(10) || 
'khác: Mặc định hiển thị theo lần sử dụng trước đó');

INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.Library.ElectronicBill.ConvertVatRatio','','','Khai báo thông tin chuyển đổi tỉ lệ thuế cho hóa đơn xuất bán nhà thuốc.' || CHR(13) || CHR(10) || 
' Giá trị khai báo có dạng <giá trị cũ>-><Giá trị mới> cho phép khai báo nhiều bộ chuyển đổi phân cách nhau bởi dấu |.' || CHR(13) || CHR(10) || 
' Đơn giá sẽ được tính theo công thức <đơn giá cũ> * (1 + <% VAT cũ> ) / (1+<% VAT mới>)' || CHR(13) || CHR(10) || 
'Ví dụ: 10->8|5->4',
'HIS.Desktop.Plugins.TransactionBill,HIS.Desktop.Plugins.Transaction,HIS.Desktop.Plugins.TransactionBillTwoInOne,HIS.Desktop.Plugins.TransactionEInvoice,HIS.Desktop.Plugins.EInvoiceCreate,HIS.Desktop.Plugins.ElectronicBillTotal');

COMMIT;