update acs_module set icon_link = 'button.png' where module_link = 'ACS.Desktop.Plugins.AcsControl';
update acs_module set icon_link = 'vi-tri.png' where module_link = 'HIS.Desktop.Plugins.HisAccidentLocation';
update acs_module set icon_link = 'cham-soc.png' where module_link = 'HIS.Desktop.Plugins.CareTypeList';
update acs_module set icon_link = 'mu-bao-hiem.png' where module_link = 'HIS.Desktop.Plugins.HisAccidentHelmet';
update acs_module set icon_link = 'ra-vien.png' where module_link = 'HIS.Desktop.Plugins.HisTreatmentEndType';
update acs_module set icon_link = 'module.png' where module_link = 'HIS.Desktop.Plugins.HisExeServiceModule';
update acs_module set icon_link = 'thiet-lap.png' where module_link = 'HIS.Desktop.Plugins.ServiceKsk';
update acs_module set icon_link = 'thiet-lap.png' where module_link = 'HIS.Desktop.Plugins.RestRetrType';
update acs_module set icon_link = 'thiet-lap.png' where module_link = 'HIS.Desktop.Plugins.BedBsty';
update acs_module set icon_link = 'vai-tro.png' where module_link = 'HIS.Desktop.Plugins.TreatmentType';

update acs_module set icon_link = 'thiet-lap.png' where module_link = 'HIS.Desktop.Plugins.SarUserReportTypeList';
update acs_module set icon_link = 'thiet-lap.png' where module_link = 'HIS.Desktop.Plugins.RoomAccount';
update acs_module set icon_link = 'thiet-lap.png' where module_link = 'HIS.Desktop.Plugins.ExecuteRoleUser';
update acs_module set icon_link = 'thiet-lap.png' where module_link = 'HIS.Desktop.Plugins.ImpMestTypeUser';

update acs_module set icon_link = 'no-tien.png' where module_link = 'HIS.Desktop.Plugins.HisOweType';
update acs_module set icon_link = 'vitamin.png' where module_link = 'HIS.Desktop.Plugins.VitaminA';
update acs_module set icon_link = 'vitamin.png' where module_link = 'HIS.Desktop.Plugins.VitaminAList';

update acs_module_group set icon_link = 'to-chuc.png' where module_group_code = 'TC';
update acs_module_group set icon_link = 'vitamin.png' where module_group_code = 'VTMA';

update acs_module set module_name = 'Tiếp đón tiêm chủng VTM A' where module_link = 'HIS.Desktop.Plugins.RegisterV3';

insert into acs_module_group (module_group_code, module_group_name, icon_link) values ('KIOSK','Ki-ốt','kiosk.png'); --db release thì sửa id cho đẹp
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'KIOSK') where module_link = 'HIS.Desktop.Plugins.RegisterNumber';
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'KIOSK') where module_link = 'HIS.Desktop.Plugins.RegisterExamKiosk';
