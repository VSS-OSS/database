update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'TI') where module_link = 'HIS.Desktop.Plugins.ExecuteBedRoomSummary';

update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'XN') where module_link = 'HIS.Desktop.Plugins.SampleCollectionRoom';
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'TI') where module_link = 'HIS.Desktop.Plugins.ConnectionTest';
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'TI') where module_link = 'HIS.Desktop.Plugins.ExecuteRoomPartialKXN';

insert into acs_module_group(module_group_code,module_group_name) values ('SKSS','Sức khỏe sinh sản'); --db release thì sửa id cho đẹp
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'SKSS') where module_link = 'TYT.Desktop.Plugins.FetusAbortionList';
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'SKSS') where module_link = 'TYT.Desktop.Plugins.TYTFetusExamList';
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'SKSS') where module_link = 'TYT.Desktop.Plugins.TYTFetusBornList';

update acs_module set icon_link = 'bo-phan.png' where module_link = 'HIS.Desktop.Plugins.HisDepartment';
update acs_module set icon_link = 'bo-phan.png' where module_link = 'HIS.Desktop.Plugins.RoomGroup';

update acs_module set icon_link = 'module.png' where module_link = 'ACS.Desktop.Plugins.AcsModule';
update acs_module set icon_link = 'module.png' where module_link = 'ACS.Desktop.Plugins.AcsModuleGroup';