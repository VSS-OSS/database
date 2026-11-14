update acs_module set icon_link = 'benh-an.png', module_group_id = (select id from acs_module_group where module_group_code = 'DMC') where module_link = 'HIS.Desktop.Plugins.HisMediRecordType';
update acs_module set icon_link = 'pttt.png' where module_link = 'HIS.Desktop.Plugins.HisImportPtttTable';
