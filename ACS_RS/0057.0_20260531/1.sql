DECLARE
APP_ID NUMBER;
BEGIN
    SELECT ID INTO APP_ID FROM ACS_APPLICATION WHERE APPLICATION_CODE = 'HIS';
-- la menu
        INSERT INTO ACS_MODULE(MODULE_NAME, MODULE_LINK, IS_VISIBLE, APPLICATION_ID, ICON_LINK)
            VALUES ('Đăng ký gói dịch vụ', 'HIS.Desktop.Plugins.PatientPackageRegister', 1, APP_ID, 'hop-dong.png');
        INSERT INTO ACS_MODULE(MODULE_NAME, MODULE_LINK, IS_VISIBLE, APPLICATION_ID, ICON_LINK)
            VALUES ('Danh sách gói dịch vụ', 'HIS.Desktop.Plugins.HisPatientPackage', 1, APP_ID, 'hop-dong.png');
        INSERT INTO ACS_MODULE(MODULE_NAME, MODULE_LINK, IS_VISIBLE, APPLICATION_ID, ICON_LINK)
            VALUES ('Kết quả tư vấn dịch vụ', 'HIS.Desktop.Plugins.HisServiceConsult', null, APP_ID, null);
        COMMIT;
END;


