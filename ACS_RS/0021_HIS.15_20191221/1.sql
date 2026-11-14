update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'NXT') where module_link in ('HIS.Desktop.Plugins.HisExportChmsList');
update acs_module set module_name = 'Văn bản ký điện tử trong hồ sơ bệnh án' where module_link = 'HIS.Desktop.Plugins.EmrDocument';
--Bỏ module HIS.Desktop.Plugins.BedRoomPartial ra khỏi nhóm menu (do module này là module chính người dùng sẽ dùng khi làm việc ở buồng bệnh)
update acs_module set module_group_id = null where module_link = 'HIS.Desktop.Plugins.BedRoomPartial';