DECLARE
APP_ID NUMBER;
BEGIN
    SELECT ID INTO APP_ID FROM ACS_APPLICATION WHERE APPLICATION_CODE = 'HIS';         
	
	-- la menu
	INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,APPLICATION_ID,IS_VISIBLE)
			VALUES ('Cấu hình khung giờ cấp số thứ tự','HIS.Desktop.Plugins.HisNumOrderBlock','stt.png',1,APP_ID,null);
    
	INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,APPLICATION_ID,IS_VISIBLE)
			VALUES ('Chọn khung giờ khám','HIS.Desktop.Plugins.HisNumOrderBlockChooser','stt.png',1,APP_ID,null);                               
END;