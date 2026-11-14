DECLARE
APP_ID NUMBER;
BEGIN
    SELECT ID INTO APP_ID FROM ACS_APPLICATION WHERE APPLICATION_CODE = 'HIS';
--- khong phai menu
    INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,APPLICATION_ID,IS_VISIBLE,ICON_LINK)
                VALUES ('Danh sách hồ sơ tử vong','HIS.Desktop.Plugins.DeathInformationList',APP_ID,1,'y-lenh.png');
    INSERT INTO ACS_MODULE(MODULE_NAME,MODULE_LINK,APPLICATION_ID,IS_VISIBLE,ICON_LINK)
                VALUES ('Danh sách hồ sơ chứng sinh','HIS.Desktop.Plugins.InfantInformationList',APP_ID,1,'y-lenh.png');
END;
    