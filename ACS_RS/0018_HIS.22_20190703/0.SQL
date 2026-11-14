update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'TL') where module_link = 'HIS.Desktop.Plugins.HisCaroAccountBook';
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'KHTH') where module_link = 'HIS.Desktop.Plugins.ReportCountTreatment';

update acs_module set module_name = 'Định mức bào chế thuốc', module_group_id = (select id from acs_module_group where module_group_code = 'TVTM') where module_link = 'HIS.Desktop.Plugins.MetyMaty';
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'TVTM') where module_link = 'HIS.Desktop.Plugins.MatyMaty';
