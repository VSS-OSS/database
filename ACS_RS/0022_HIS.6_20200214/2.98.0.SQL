DECLARE
APP_ID NUMBER;
BEGIN
    SELECT ID INTO APP_ID FROM ACS_APPLICATION WHERE APPLICATION_CODE = 'HIS';         
	-- la menu
		INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,MODULE_GROUP_ID,APPLICATION_ID,IS_VISIBLE)
                VALUES ('Loại mẫu bệnh phẩm','LIS.Desktop.Plugins.LisSampleType','mau-benh-pham.png',null,(SELECT A.ID FROM ACS_MODULE_GROUP A WHERE A.MODULE_GROUP_CODE = 'XN'),APP_ID,1); 
		INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,MODULE_GROUP_ID,APPLICATION_ID,IS_VISIBLE)
                VALUES ('Trường hợp bệnh','HIS.Desktop.Plugins.HisPatientCase','benh-nhan.png',null,(SELECT A.ID FROM ACS_MODULE_GROUP A WHERE A.MODULE_GROUP_CODE = 'NB'),APP_ID,1); 
	--- khong phai menu 
		INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,IS_ANONYMOUS,APPLICATION_ID)
                VALUES ('Chi tiết phiếu tổng hợp suất ăn','HIS.Desktop.Plugins.MealRationDetail',1,APP_ID);      
	
                                   
END;