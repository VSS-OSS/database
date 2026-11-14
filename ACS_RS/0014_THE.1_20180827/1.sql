update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'TC') where module_link = 'THE.Desktop.Plugins.TheRoom';
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'TC') where module_link = 'THE.Desktop.Plugins.TheDepartment';
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'TC') where module_link = 'THE.Desktop.Plugins.TheBranch';
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'TC') where module_link = 'THE.Desktop.Plugins.RoomAccount';

update acs_module set IS_ANONYMOUS = 1 where module_link ='THE.Desktop.Plugins.TapCard';