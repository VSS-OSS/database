DECLARE
APP_ID NUMBER;
BEGIN
    SELECT ID INTO APP_ID FROM ACS_APPLICATION WHERE APPLICATION_CODE = 'HIS';         
-- la menu
	INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,MODULE_GROUP_ID,APPLICATION_ID,IS_VISIBLE)
          VALUES ('Yêu cầu bù cơ số','HIS.Desktop.Plugins.CompensationCreateSelect','xuat-kho.png',1,(SELECT A.ID FROM ACS_MODULE_GROUP A WHERE A.MODULE_GROUP_CODE = 'NXT'),APP_ID,1);
    
--- khong phai menu 
    INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,IS_ANONYMOUS,APPLICATION_ID)
                VALUES ('Tùy biến nút','HIS.Desktop.Plugins.ModuleButtonCustomize',1,APP_ID); 
INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,IS_ANONYMOUS,APPLICATION_ID)
                VALUES ('Yêu cầu bù cơ số theo thiết lập','HIS.Desktop.Plugins.CompensationByBaseCreate',1,APP_ID);							
END;





