DECLARE
BEGIN
    update acs_module set MODULE_NAME = 'Nguyên nhân tai nạn', MODULE_GROUP_ID = (SELECT A.ID FROM ACS_MODULE_GROUP A WHERE A.MODULE_GROUP_CODE = 'DMC') where module_link = 'HIS.Desktop.Plugins.HisAccidentHurtType';
	update acs_module set MODULE_GROUP_ID = (SELECT A.ID FROM ACS_MODULE_GROUP A WHERE A.MODULE_GROUP_CODE = 'DMC') where module_link = 'HIS.Desktop.Plugins.HisAccidentHelmet';
	update acs_module set MODULE_GROUP_ID = (SELECT A.ID FROM ACS_MODULE_GROUP A WHERE A.MODULE_GROUP_CODE = 'DMC') where module_link = 'HIS.Desktop.Plugins.HisAccidentLocation';
	update acs_module set MODULE_GROUP_ID = (SELECT A.ID FROM ACS_MODULE_GROUP A WHERE A.MODULE_GROUP_CODE = 'DMC') where module_link = 'HIS.Desktop.Plugins.HisAccidentCare';
	
	
	update acs_module set module_name = 'Đối tượng bệnh nhân (phụ)' where module_link = 'HIS.Desktop.Plugins.HisPatientTypeSub';
	update acs_module set module_name = 'Kho - Đối tượng (phụ)' where module_link = 'HIS.Desktop.Plugins.MestPatySub';
	update acs_module set module_name = 'Cấu hình máy in', icon_link = 'in.png', MODULE_GROUP_ID = (SELECT A.ID FROM ACS_MODULE_GROUP A WHERE A.MODULE_GROUP_CODE = 'HT') where module_link = 'HIS.Desktop.Plugins.ConfigPrinter';
	
END;



delete from acs_module_group where MODULE_GROUP_CODE = 'TNTT';

update acs_module_group set module_group_name = 'Thiết lập', module_group_CODE = 'TL' where module_group_code = 'CD';

update acs_module set is_visible = null where module_link = 'SAR.Desktop.Plugins.SarPrintList';