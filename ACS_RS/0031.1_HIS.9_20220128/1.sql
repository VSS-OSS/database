DECLARE
APP_ID NUMBER;
BEGIN
    SELECT ID INTO APP_ID FROM ACS_APPLICATION WHERE APPLICATION_CODE = 'HIS';                
--- khong phai menu 
    INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,IS_ANONYMOUS,APPLICATION_ID)
                VALUES ('Thông tin dịch tễ','HIS.Desktop.Plugins.EpidemiologyInfo',1,APP_ID);                                
END;