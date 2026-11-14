insert into acs_module_group (module_group_code, module_group_name, icon_link) values ('KHTH','Kế hoạch tổng hợp','y-te.png'); --db release thì sửa id cho đẹp

update acs_module set module_name = 'Xử lý yêu cầu' where module_link = 'HIS.Desktop.Plugins.ExecuteRoom';