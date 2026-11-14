delete from acs_module_role a where exists (select 1 from acs_module b where a.module_id = b.id and b.module_link = 'HIS.Desktop.Plugins.HisServiceUnit');
delete from acs_module where module_link = 'HIS.Desktop.Plugins.HisServiceUnit';
delete from acs_module_role a where exists (select 1 from acs_module b where a.module_id = b.id and b.module_link = 'HIS.Desktop.Plugins.HisServicePackage');
delete from acs_module where module_link = 'HIS.Desktop.Plugins.HisServicePackage';