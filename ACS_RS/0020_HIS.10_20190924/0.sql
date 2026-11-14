INSERT INTO "ACS_RS"."ACS_MODULE_GROUP" (MODULE_GROUP_CODE, MODULE_GROUP_NAME, ICON_LINK) VALUES ('GD', 'Giao dịch', 'tien-mat.png');
update acs_module set module_name = 'Thanh toán xuất bán' where module_link = 'HIS.Desktop.Plugins.MedicineSaleBill';
update acs_module set is_visible = 1 where module_link = 'HIS.Desktop.Plugins.TransactionDeposit';

--Câu lệnh dưới gom nhóm 1 số module vào group
--Nên chỉ chạy trên db release hoặc db của các viện chưa chạy chính thức
--Các viện đã chạy chính thức phần mềm thì không chạy script này để không ảnh hưởng đến giao diện thói quen của nsd
--update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'GD') where module_link in ('HIS.Desktop.Plugins.DepositRequest','HIS.Desktop.Plugins.InvoiceCreate','HIS.Desktop.Plugins.TransactionBillSelect','HIS.Desktop.Plugins.CashCollect','HIS.Desktop.Plugins.TransactionList','HIS.Desktop.Plugins.TransactionDeposit','HIS.Desktop.Plugins.PharmacyCashier','HIS.Desktop.Plugins.MedicineSaleBill');