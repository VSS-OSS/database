DELETE HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.MedicineSaleBill.VatOption';

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.TransactionList.ElectronicBill.VatOption',null,'Cấu hình lưu thông tin VAT tại chi tiết thanh toán khi xuất hóa đơn điện tử cho giao dịch xuất bán.'  || CHR(13) || CHR(10) ||
'1: Lưu thông tin VAT nhập'  || CHR(13) || CHR(10) ||
'2: Không lưu thông tin VAT  '  || CHR(13) || CHR(10) ||
'Khác 1,2: Lưu thông tin VAT xuất','HIS.Desktop.Plugins.TransactionList');

UPDATE HIS_CONFIG SET DESCRIPTION = 'Khai báo thông tin địa chỉ liên thông cổng dược quốc gia. VD:https://daotao.duocquocgia.com.vn' WHERE KEY = 'HIS.Desktop.Plugins.ContactDrugstore__Address_Connect_DuocQuocGia';

COMMIT;