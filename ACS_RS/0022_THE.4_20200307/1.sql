DECLARE
APP_ID NUMBER;
BEGIN
    SELECT ID INTO APP_ID FROM ACS_APPLICATION WHERE APPLICATION_CODE = 'THE';         
        -- la menu
          INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,MODULE_GROUP_ID,APPLICATION_ID,IS_VISIBLE)
                VALUES ('Danh sách đăng ký MS','COS.Desktop.Plugins.CosRegisterList','chu-the.png',NULL,NULL,APP_ID,1);        
         INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,MODULE_GROUP_ID,APPLICATION_ID,IS_VISIBLE)
                VALUES ('Duyệt yêu cầu cập nhật vân tay','COS.Desktop.Plugins.UpdateFingerprintApprove','chu-the.png',NULL,NULL,APP_ID,1); 
END;        
       






