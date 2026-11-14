DECLARE
    app_id   NUMBER;
BEGIN
    SELECT id INTO app_id FROM acs_application WHERE application_code = 'HIS';
-- la menu
    INSERT INTO acs_module (module_name, module_link, icon_link, is_anonymous, module_group_id, application_id, is_visible) 
        VALUES ('Chợ HIS mở', 'HIS.Desktop.Plugins.HisOpenStore', 'tai-khoan-tien.png', null, null, app_id, 1);
    
    COMMIT;
END;