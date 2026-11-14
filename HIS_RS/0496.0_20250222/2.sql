UPDATE HIS_CONFIG
    SET
        VALUE_BK = VALUE,
        VALUE = NULL,
        DEFAULT_VALUE_BK = DEFAULT_VALUE,
        DEFAULT_VALUE = NULL,
        DESCRIPTION = 'Khai báo ID của tổ chức (bệnh viện) trên hệ thống vcong.vn'
WHERE
    KEY = 'HIS.Desktop.VPLUS_CUSTOMER_INFO';

COMMIT;