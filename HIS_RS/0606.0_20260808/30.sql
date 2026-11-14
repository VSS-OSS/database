INSERT INTO HIS_CONFIG
    (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
    'HIS.Desktop.Plugins.IsCheckPharmacology',
    '',
    'Giá trị 1: thực hiện kiểm tra các thuốc có cùng dược lý, ngược lại không kiểm tra',
    '01370',
    ''
FROM DUAL
WHERE NOT EXISTS
(
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'HIS.Desktop.Plugins.IsCheckPharmacology'
);
COMMIT;