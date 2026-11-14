update acs_module set module_name = 'Danh sách mượn HSBA' where module_link = 'HIS.Desktop.Plugins.TreatmentBorrowList';
update acs_module set module_name = 'Chọn phòng (F12)' where module_link = 'HIS.Desktop.Plugins.ChooseRoom';

update acs_module set icon_link = 'ky-vien-phi.png' where module_link = 'HIS.Desktop.Plugins.FinancePeriod';
update acs_module set icon_link = 'ky-vien-phi.png' where module_link = 'HIS.Desktop.Plugins.PeriodList';
update acs_module set icon_link = 'ky-vien-phi.png' where module_link = 'HIS.Desktop.Plugins.PeriodDepartmentList';
update acs_module set icon_link = 'tang-giam.png' where module_link = 'HIS.Desktop.Plugins.ExpenseTypeList';

update acs_module set icon_link = 'tam-ung.png' where module_link = 'HIS.Desktop.Plugins.DepositRequest';
update acs_module set icon_link = 'hoa-don.png' where module_link = 'HIS.Desktop.Plugins.InvoiceCreate';
update acs_module set icon_link = 'benh-an-dien-tu.png' where module_link = 'EMR.Desktop.Plugins.EmrTreatmentList';
update acs_module set icon_link = 'giao-dich.png' where module_link = 'HIS.Desktop.Plugins.TransactionList';
update acs_module set icon_link = 'vien-phi.png' where module_link = 'HIS.Desktop.Plugins.Transaction';
update acs_module set icon_link = 'phong-thu-ngan.png' where module_link = 'HIS.Desktop.Plugins.HisCashierRoom';


update acs_module_group set icon_link = 'benh-an-dien-tu.png' where module_group_code = 'BADT';
update acs_module_group set icon_link = 'loi-nhuan.png' where module_group_code = 'HTTC';
