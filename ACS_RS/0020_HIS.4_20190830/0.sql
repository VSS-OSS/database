update acs_module a set module_name = 'Phòng chỉ định - Phòng thực hiện' where a.module_link = 'HIS.Desktop.Plugins.ExroRoom';
update acs_module a set module_name = 'Phòng chỉ định - Loại thuốc' where a.module_link = 'HIS.Desktop.Plugins.MedicineTypeRoom';
update acs_module a set module_name = 'Control ẩn', a.module_group_id = (select id from acs_module_group b where b.module_group_code = 'HT') where a.module_link = 'SDA.Desktop.Plugins.SdaHideControl';
delete from acs_module where module_link = 'HIS.Desktop.Plugins.MestPatySub';
