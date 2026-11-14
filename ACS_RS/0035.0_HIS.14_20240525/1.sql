DECLARE
    app_id   NUMBER;
BEGIN
    SELECT id INTO app_id FROM acs_application WHERE application_code = 'HIS';
-- la menu

    INSERT INTO acs_module (module_name, module_link, icon_link, is_anonymous, module_group_id, application_id, is_visible) 
        VALUES ('Chi tiết báo cáo chợ nguồn mở', 'HIS.Desktop.Plugins.OpensourceHisStoreReportDetail', NULL, NULL, NULL, app_id, NULL);

    INSERT INTO acs_module (module_name, module_link, icon_link, is_anonymous, module_group_id, application_id, is_visible)
        VALUES ('Điều tiết thầu', 'HIS.Desktop.Plugins.BidRegulation', NULL, NULL, NULL, app_id, NULL);
    
    COMMIT;
END;