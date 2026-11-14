INSERT INTO HIS_CONFIG
    (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
    'HIS.Desktop.Plugins.AssignService.ConfirmExecuteRoomWhenSave',
    '',
    'Hiển thị thông báo xác nhận phòng xử lý khi lưu chỉ định dịch vụ kỹ thuật'
    || CHR(13) || CHR(10) ||
    '1: Bật hiển thị thông báo xác nhận'
    || CHR(13) || CHR(10) ||
    'Khác 1 hoặc không khai báo: Tắt',
    '01375',
    'HIS.Desktop.Plugins.AssignService'
FROM DUAL
WHERE NOT EXISTS
(
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'HIS.Desktop.Plugins.AssignService.ConfirmExecuteRoomWhenSave'
);

COMMIT;