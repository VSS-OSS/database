update acs_module set IS_VISIBLE = null where module_link = 'HIS.Desktop.Plugins.ImpMestBlood';
delete from acs_module_role a where exists (select 1 from acs_module b where a.module_id = b.id and b.module_link = 'HIS.Desktop.Plugins.ExpMestHcsCreate');
delete from acs_module where module_link = 'HIS.Desktop.Plugins.ExpMestHcsCreate';
update acs_module set num_order = 1 where module_link = 'HIS.Desktop.Plugins.ChooseRoom';

DECLARE
APP_ID NUMBER;
BEGIN
    SELECT ID INTO APP_ID FROM ACS_APPLICATION WHERE APPLICATION_CODE = 'HIS';
	
    update acs_module set module_group_id = (SELECT A.ID FROM ACS_MODULE_GROUP A WHERE A.MODULE_GROUP_CODE = 'TVTM') where module_link = 'HIS.Desktop.Plugins.MetyMaty';
	update acs_module set module_group_id = (SELECT A.ID FROM ACS_MODULE_GROUP A WHERE A.MODULE_GROUP_CODE = 'TC') where module_link = 'HIS.Desktop.Plugins.EkipTemp';
END;