DECLARE
APP_ID NUMBER;
BEGIN
    SELECT ID INTO APP_ID FROM ACS_APPLICATION WHERE APPLICATION_CODE = 'THE';         
        -- la menu 
        INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,MODULE_GROUP_ID,APPLICATION_ID,IS_VISIBLE)
                VALUES ('Trạng thái kết nối','DKK.Desktop.Plugins.DkkHospitalStatus','benh-vien.png',NULL,NULL,APP_ID,1); 
				
		INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,MODULE_GROUP_ID,APPLICATION_ID,IS_VISIBLE)
                VALUES ('Quẹt thẻ 2','THE.Desktop.Plugins.ConnectionDeviceGateway','quet-the.png',NULL,(select id from acs_module_group where module_group_code = 'KNDD'),APP_ID,1); 
END;