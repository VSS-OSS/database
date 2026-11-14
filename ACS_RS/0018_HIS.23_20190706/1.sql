delete from acs_module_role a where exists (select 1 from acs_module b where b.id = a.module_id and b.module_link = 'HIS.Desktop.Plugins.HisPatientTypeSub');
delete from acs_module where module_link = 'HIS.Desktop.Plugins.HisPatientTypeSub';

