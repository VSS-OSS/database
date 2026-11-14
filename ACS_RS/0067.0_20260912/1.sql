DECLARE
  APP_ID NUMBER;
  V_COUNT NUMBER;
BEGIN
  SELECT ID INTO APP_ID FROM ACS_APPLICATION WHERE APPLICATION_CODE = 'HIS';

  SELECT COUNT(*) INTO V_COUNT FROM ACS_MODULE
   WHERE MODULE_LINK = 'HIS.Desktop.Plugins.PaanExecuteList';

  IF V_COUNT = 0 THEN
    INSERT INTO ACS_MODULE(MODULE_NAME, MODULE_LINK, ICON_LINK, IS_ANONYMOUS,
                           APPLICATION_ID, IS_VISIBLE, MODULE_GROUP_ID)
    VALUES ('Xử lý giải phẫu bệnh',
            'HIS.Desktop.Plugins.PaanExecuteList',
            'mau-benh-pham.png',
            1,
            APP_ID,
            1,
            -- Nhom 'XN' (Xet nghiem) cho gan nghia voi Giai phau benh.
            -- Muon doi nhom khac thi sua ma o day, KHONG can tao nhom moi.
            (SELECT ID FROM ACS_MODULE_GROUP WHERE MODULE_GROUP_CODE = 'XN'));
    COMMIT;
  END IF;
END;



