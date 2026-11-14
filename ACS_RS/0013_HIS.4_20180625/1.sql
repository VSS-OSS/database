REM INSERTING into ACS_MODULE_GROUP
SET DEFINE OFF;
Insert into ACS_MODULE_GROUP (MODULE_GROUP_CODE,MODULE_GROUP_NAME) values ('PMTK','Phần mềm Tài khoản');

update acs_module set module_name = 'Tài khoản - Loại nhập', icon_link = 'tai-khoan.png' where module_link = 'HIS.Desktop.Plugins.ImpMestTypeUser';

DECLARE
BEGIN
    update acs_module set MODULE_GROUP_ID = (SELECT A.ID FROM ACS_MODULE_GROUP A WHERE A.MODULE_GROUP_CODE = 'PMTK') where module_link = 'HIS.Desktop.Plugins.AcsUser';
	update acs_module set MODULE_GROUP_ID = (SELECT A.ID FROM ACS_MODULE_GROUP A WHERE A.MODULE_GROUP_CODE = 'PMTK') where module_link = 'HIS.Desktop.Plugins.SarUserReportTypeList';
	update acs_module set MODULE_GROUP_ID = (SELECT A.ID FROM ACS_MODULE_GROUP A WHERE A.MODULE_GROUP_CODE = 'PMTK') where module_link = 'HIS.Desktop.Plugins.ExecuteRoleUser';
	update acs_module set MODULE_GROUP_ID = (SELECT A.ID FROM ACS_MODULE_GROUP A WHERE A.MODULE_GROUP_CODE = 'PMTK') where module_link = 'HIS.Desktop.Plugins.ImpMestTypeUser';
	update acs_module set MODULE_GROUP_ID = (SELECT A.ID FROM ACS_MODULE_GROUP A WHERE A.MODULE_GROUP_CODE = 'PMTK') where module_link = 'HIS.Desktop.Plugins.RoomAccount';
	update acs_module set MODULE_GROUP_ID = (SELECT A.ID FROM ACS_MODULE_GROUP A WHERE A.MODULE_GROUP_CODE = 'PMTK') where module_link = 'HIS.Desktop.Plugins.RoomTypeModule';
END;