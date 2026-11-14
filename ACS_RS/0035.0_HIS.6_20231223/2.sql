UPDATE ACS_MODULE
    SET
        MODULE_GROUP_ID = (SELECT ID FROM ACS_MODULE_GROUP WHERE MODULE_GROUP_CODE = 'HT'),
        MODULE_NAME = 'Cấu hình hệ thống hóa đơn điện tử'
WHERE
    MODULE_LINK = 'HIS.Desktop.Plugins.HisEinvoiceType';
COMMIT;