insert into acs_module_group(module_group_code,module_group_name) values ('SKSS','Sức khỏe sinh sản'); --db release thì sửa id cho đẹp

update acs_module set icon_link = 'bo-phan.png' where module_link = 'THE.Desktop.Plugins.TheBranch';
update acs_module set icon_link = 'bo-phan.png' where module_link = 'THE.Desktop.Plugins.TheDepartment';

update acs_module set icon_link = 'module.png' where module_link = 'ACS.Desktop.Plugins.AcsModule';
update acs_module set icon_link = 'module.png' where module_link = 'ACS.Desktop.Plugins.AcsModuleGroup';
update acs_module set icon_link = 'button.png' where module_link = 'ACS.Desktop.Plugins.AcsControl';

update acs_module set icon_link = 'thiet-lap.png' where module_link = 'HIS.Desktop.Plugins.SarUserReportTypeList';
update acs_module set icon_link = 'thiet-lap.png' where module_link = 'THE.Desktop.Plugins.RoomAccount';

update acs_module_group set icon_link = 'to-chuc.png' where module_group_code = 'TC';
update acs_module set icon_link = 'cau-hinh.png' where module_link = 'HIS.Desktop.Plugins.SdaConfigApp';
update acs_module set icon_link = 'cau-hinh.png' where module_link = 'HIS.Desktop.Plugins.ConfigAppUser';
update acs_module set icon_link = 'cau-hinh.png' where module_link = 'HIS.Desktop.Plugins.SdaConfigAppUser';

update acs_module set module_name = 'Danh sách nộp tiền mặt' where module_link = 'TMT.Desktop.Plugins.TmtDeposit';
update acs_module set module_name = 'Danh sách rút tiền mặt' where module_link = 'TMT.Desktop.Plugins.TmtWithDraw';