insert into acs_module_group (module_group_code,module_group_name,icon_link) values ('SBLHD','Sổ biên lai/hóa đơn','so-hoa-don.png');

update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'SBLHD') where module_link in ('HIS.Desktop.Plugins.TransactionBillListPrint','HIS.Desktop.Plugins.HisUserAccountBook','HIS.Desktop.Plugins.HisAccountBookList','HIS.Desktop.Plugins.InvoiceBook');

update acs_module set icon_link = 'in.png' where module_link in ('HIS.Desktop.Plugins.TransactionBillListPrint');