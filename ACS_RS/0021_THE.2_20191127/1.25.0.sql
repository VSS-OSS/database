DECLARE
APP_ID NUMBER;
BEGIN
    SELECT ID INTO APP_ID FROM ACS_APPLICATION WHERE APPLICATION_CODE = 'THE';         
        -- la menu
        INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,MODULE_GROUP_ID,APPLICATION_ID,IS_VISIBLE)
                VALUES ('Tạo hồ sơ','THE.Desktop.Plugins.CosRegister','chu-the.png',1,NULL,APP_ID,1);
				
        --- khong phai menu 
    INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,IS_ANONYMOUS,APPLICATION_ID)
                VALUES ('Vai trò tài khoản','ACS.Desktop.Plugins.AcsRoleUser',null,APP_ID);
END;        
