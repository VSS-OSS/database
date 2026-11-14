DECLARE
APP_ID NUMBER;
BEGIN
    SELECT ID INTO APP_ID FROM ACS_APPLICATION WHERE APPLICATION_CODE = 'HIS';   
		--là menu
	  INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,MODULE_GROUP_ID,APPLICATION_ID,IS_VISIBLE)
                VALUES ('Chặn xuất vật tư theo khoa','HIS.Desktop.Plugins.HisMestMatyDepaList','vat-tu.png',NULL,(SELECT A.ID FROM ACS_MODULE_GROUP A WHERE A.MODULE_GROUP_CODE = 'TL'),APP_ID,1);
	--- khong phai menu 
    INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,IS_ANONYMOUS,APPLICATION_ID)
                VALUES ('Cập nhật loại bệnh phẩm','HIS.Desktop.Plugins.ServiceReqUpdateSampleType',1,APP_ID);   
                                   
END;


