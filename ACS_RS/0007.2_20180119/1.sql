update acs_module set module_name = 'Xuất bù cơ số' where module_link = 'HIS.Desktop.Plugins.ExpMestBCSCreate';
update acs_module set module_name = 'Tạo loại thuốc' where module_link = 'HIS.Desktop.Plugins.MedicineTypeCreate';
update acs_module set module_name = 'Tạo loại vật tư' where module_link = 'HIS.Desktop.Plugins.MaterialTypeCreate';
update acs_module set icon = 'noi-dung-mau.png' where module_link = 'HIS.Desktop.Plugins.SereServTemplate';
update acs_module set icon = 'cache.png' where module_link = 'HIS.Desktop.Plugins.HisCacheMonitor';
update acs_module set icon = 'phong.png' where module_link = 'HIS.Desktop.Plugins.HisReceptionRoom';
update acs_module set icon = 'dich-vu.png' where module_link = 'HIS.Desktop.Plugins.CareTypeList';
update acs_module set icon = 'dich-vu.png' where module_link = 'HIS.Desktop.Plugins.HisServSegr';
update acs_module set icon = 'benh-nhan.png' where module_link = 'HIS.Desktop.Plugins.HisBornResult';
update acs_module set icon = 'benh-nhan.png' where module_link = 'HIS.Desktop.Plugins.HisBornPosition';
update acs_module set icon = 'tai-chinh.png' where module_link = 'HIS.Desktop.Plugins.ExpenseTypeList';
update acs_module set module_name = 'Cấu hình tài khoản' where module_link = 'HIS.Desktop.Plugins.ConfigAppUser';
update acs_module set module_name = 'Cấu hình tài khoản (code)' where module_link = 'HIS.Desktop.Plugins.SdaConfigApp';
update acs_module set module_name = 'Chặn kê thuốc theo khoa' where module_link = 'HIS.Desktop.Plugins.HisMestMetyDepa';
update acs_module set module_name = 'Nhóm báo cáo' where module_link = 'HIS.Desktop.Plugins.HisReportTypeCat';
update acs_module set module_name = 'Dịch vụ - Nhóm báo cáo' where module_link = 'HIS.Desktop.Plugins.HisServiceRetyCat';
update acs_module set module_name = 'Đơn vị tính' where module_link = 'HIS.Desktop.Plugins.HisServiceUnitEdit';
update acs_module set module_name = 'Loại máy xét nghiệm' where module_link = 'HIS.Desktop.Plugins.LisMachineType';
update acs_module set module_name = 'Nhật ký tác động' where module_link = 'Inventec.Desktop.Plugins.EventLog';
	
update acs_control set control_name = 'Tải lại cấu hình MOS' where control_name = 'Reset cấu hình MOS';
insert into acs_control (control_code,control_name,module_id) values ('BTN000006','Tải lại cấu hình MOS',
(select id from acs_module where module_link = 'HIS.Desktop.Plugins.MenuAll'));
