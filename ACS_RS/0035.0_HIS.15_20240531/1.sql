DECLARE
    app_id   NUMBER;
BEGIN
    SELECT id INTO app_id FROM acs_application WHERE application_code = 'HIS';
-- la menu

    INSERT INTO acs_module (module_name, module_link, icon_link, is_anonymous, module_group_id, application_id, is_visible) 
        VALUES ('Liên thông dữ liệu HSSK SYT', 'HIS.Desktop.Plugins.SyncHsskSyt', 'bhyt.png', NULL, (SELECT ID FROM ACS_MODULE_GROUP WHERE MODULE_GROUP_CODE = 'KHTH'), app_id, 1);

    INSERT INTO acs_module (module_name, module_link, icon_link, is_anonymous, module_group_id, application_id, is_visible) 
        VALUES ('Thiết lập đối tượng thanh toán cho dịch vụ đi kèm', 'HIS.Desktop.Plugins.AncillaryServicePaty', 'thiet-lap.png', NULL, (SELECT ID FROM ACS_MODULE_GROUP WHERE MODULE_GROUP_CODE = 'TL'), app_id, 1);
    
    COMMIT;
END;