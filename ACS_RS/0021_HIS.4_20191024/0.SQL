UPDATE ACS_MODULE SET MODULE_NAME = 'Xuất hóa đơn bán thuốc' WHERE MODULE_LINK = 'HIS.Desktop.Plugins.MedicineSaleBill';

UPDATE ACS_MODULE SET IS_VISIBLE = NULL WHERE MODULE_LINK ='HIS.Desktop.Plugins.ExpMestBCSCreate';
UPDATE ACS_MODULE SET IS_VISIBLE = NULL WHERE MODULE_LINK ='HIS.Desktop.Plugins.BaseCompensationCreate';
