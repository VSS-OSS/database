INSERT INTO HIS_CONFIG
    (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
    'HIS.Desktop.Plugins.ServiceReqList.DeleteServiceReqAndChild',
    '',
    'giá trị = 1 thực hiện chặn xóa y lệnh khi có y lệnh đính kèm',
    '01360',
    ''
FROM DUAL
WHERE NOT EXISTS
(
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'HIS.Desktop.Plugins.ServiceReqList.DeleteServiceReqAndChild'
);
COMMIT;