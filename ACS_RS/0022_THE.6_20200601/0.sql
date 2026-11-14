insert into acs_module_group (module_group_code, module_group_name, icon_link) values ('KNDD', 'Kết nối đầu đọc', 'dau-doc-the.png'); --sửa lại id nếu là db release
update acs_module set module_name = 'Quẹt thẻ 3', module_group_id = (select id from acs_module_group where module_group_code = 'KNDD'), is_anonymous = 1, icon_link = 'quet-the.png' where module_link = 'COS.Desktop.Plugins.ReadCardInternal';
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'KNDD'), icon_link = 'quet-the.png' where module_link = 'COS.Desktop.Plugins.ReadCardInternal';
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'KNDD') where module_link = 'THE.Desktop.Plugins.FingerprintAuthentication';

update acs_module set module_name = 'Đầu đọc', icon_link = 'dau-doc-the.png' where module_link = 'THE.Desktop.Plugins.TosTerminal';
update acs_module set module_name = 'Mã kết nối' where module_link = 'THE.Desktop.Plugins.TosConnector';
update acs_module set module_name = 'Quyền sử dụng đầu đọc', icon_link = 'truy-xuat.png' where module_link = 'THE.Desktop.Plugins.TosTerminalConnector';
