insert into acs_module_group (module_group_code,module_group_name,icon_link) values ('BG', 'Buồng giường', 'giuong-benh.png');
insert into acs_module_group (module_group_code,module_group_name,icon_link) values ('NPT', 'Nợ phải thu', 'no-tien.png');
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'BG') where module_link in ('HIS.Desktop.Plugins.TreatmentBedRoomList', 'HIS.Desktop.Plugins.BedMapView');
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'NPT') where module_link in ('HIS.Desktop.Plugins.TreatmentFundList');
update acs_module set icon_link = 'tui-tien.png' where module_link in ('HIS.Desktop.Plugins.CashCollect');