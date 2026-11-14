DECLARE
APP_ID NUMBER;
BEGIN
    SELECT ID INTO APP_ID FROM ACS_APPLICATION WHERE APPLICATION_CODE = 'THE';         

        --- khong phai menu 
    INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,IS_ANONYMOUS,APPLICATION_ID)
                VALUES ('Duyệt phát hành lại thẻ ngân hàng','THE.Desktop.Plugins.CosCardActiveReissued',1,APP_ID);
END;        






