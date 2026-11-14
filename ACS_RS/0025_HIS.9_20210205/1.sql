DECLARE
APP_ID NUMBER;
BEGIN
    SELECT ID INTO APP_ID FROM ACS_APPLICATION WHERE APPLICATION_CODE = 'HIS';   
		
	INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,IS_ANONYMOUS,APPLICATION_ID,IS_VISIBLE, ICON_LINK, MODULE_GROUP_ID)
	VALUES ('Lý do hủy giao dịch','HIS.Desktop.Plugins.HisCancelReason',NULL,APP_ID,1, 'huy-giao-dich.png', (select id from acs_module_group where module_group_code = 'DMC'));
END;