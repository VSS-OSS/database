update acs_module set module_name = 'Phòng khám/cls/pttt' where module_link = 'HIS.Desktop.Plugins.HisExecuteRoom';
update acs_module set module_name = 'Nhập khẩu phòng khám/cls/pttt' where module_link = 'HIS.Desktop.Plugins.HisImportExecuteRoom';
update acs_module set module_name = 'Xử lý yêu cầu khám/cls/pttt' where module_link = 'HIS.Desktop.Plugins.ExecuteRoom';

insert into acs_module_group (module_group_code, module_group_name, icon_link) values ('BCDG','Bào chế đóng gói','bao-che.png'); --nếu là db release thì sửa lại id cho đẹp
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'BCDG') where module_link in ('HIS.Desktop.Plugins.HisDispenseList', 'HIS.Desktop.Plugins.MetyMaty', 'HIS.Desktop.Plugins.DispenseMedicine', 'HIS.Desktop.Plugins.PackingMaterial', 'HIS.Desktop.Plugins.MatyMaty');