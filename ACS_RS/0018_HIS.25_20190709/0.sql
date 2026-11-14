insert into acs_module_group (module_group_code, module_group_name, icon_link) values ('TTNCC', 'Thanh toán nhà cung cấp', 'doi-tac.png');
insert into acs_module_group (module_group_code, module_group_name, icon_link) values ('TD', 'Tiếp đón', 'tiep-don.png');

update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'NXT') where module_link in ('HIS.Desktop.Plugins.HisMobaImpMestList', 'HIS.Desktop.Plugins.HisImportMestMedicine', 'HIS.Desktop.Plugins.HisExportMestMedicine', 'HIS.Desktop.Plugins.ExpMestDepaCreate');

update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'TTNCC') where module_link in ('HIS.Desktop.Plugins.HisSuggestedPaymentList', 'HIS.Desktop.Plugins.HisSuggestedPayment', 'HIS.Desktop.Plugins.ImpMestPay');

update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'TD') where module_link in ('HIS.Desktop.Plugins.Register', 'HIS.Desktop.Plugins.RegisterV2', 'HIS.Desktop.Plugins.ImportRegisterByXml', 'HIS.Desktop.Plugins.RegisterV3', 'HIS.Desktop.Plugins.DepartmentTranReceive', 'HIS.Desktop.Plugins.CoTreatmentList');
