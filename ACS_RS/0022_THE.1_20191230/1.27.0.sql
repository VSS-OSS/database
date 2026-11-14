DECLARE
APP_ID NUMBER;
BEGIN
    SELECT ID INTO APP_ID FROM ACS_APPLICATION WHERE APPLICATION_CODE = 'THE';         
        -- la menu
        INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,MODULE_GROUP_ID,APPLICATION_ID,IS_VISIBLE)
                VALUES ('Đăng ký khám','THE.Desktop.Plugins.RegistrationExamination','cuoc-goi.png',1,NULL,APP_ID,1);			
        INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,MODULE_GROUP_ID,APPLICATION_ID,IS_VISIBLE)
                VALUES ('Tổng đài viên','CCS.Desktop.Plugins.CcsOperator','tong-dai-vien.png',1,NULL,APP_ID,1); 			
		INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,MODULE_GROUP_ID,APPLICATION_ID,IS_VISIBLE)
                VALUES ('Đọc thẻ nội bộ','COS.Desktop.Plugins.ReadCardInternal','the.png',NULL,NULL,APP_ID,1);  
        --- khong phai menu 
    INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,IS_ANONYMOUS,APPLICATION_ID)
                VALUES ('Danh sách thẻ BHYT','COS.Desktop.Plugins.CosBhytList',1,APP_ID);
	 INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,IS_ANONYMOUS,APPLICATION_ID)
                VALUES ('Sửa thẻ BHYT','COS.Desktop.Plugins.CosBhytUpdate',1,APP_ID);
END;        
       






