DECLARE
APP_ID NUMBER;
BEGIN
    SELECT ID INTO APP_ID FROM ACS_APPLICATION WHERE APPLICATION_CODE = 'HIS';         
-- la menu
       INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,ICON_LINK,IS_ANONYMOUS,MODULE_GROUP_ID,APPLICATION_ID,IS_VISIBLE)
                VALUES ('Thuốc/vật tư bệnh nhân đã dùng','HIS.Desktop.Plugins.MedicineIsUsedPatient','thuoc.png',NULL,NULL,APP_ID,1); 
                                              
END;