--Sửa lại các menu

--Cập nhật nhóm chức năng
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'TVTM') where module_link = 'HIS.Desktop.Plugins.HisMedicineLine';
update acs_module set module_group_id = (select id from acs_module_group where module_group_code = 'DMC') where module_link = 'HIS.Desktop.Plugins.HisManufacturer';

--Bỏ không phải menu
update acs_module set is_visible = null where module_link in ('SAR.Desktop.Plugins.SarPrintList', 'HIS.Desktop.Plugins.OtherForms', 'HIS.Desktop.Plugins.BidUpdate', 'HIS.Desktop.Plugins.BidDetail');

--Cập nhật icon
update acs_module set icon_link = 'noi-dung-mau.png' where module_link = 'HIS.Desktop.Plugins.TextLibrary';
update acs_module set icon_link = 'thiet-lap.png' where module_link = 'HIS.Desktop.Plugins.RoomMachine';


--Xóa module thừa
delete from acs_module where module_link = 'HIS.Desktop.Plugins.ReportTypeList';