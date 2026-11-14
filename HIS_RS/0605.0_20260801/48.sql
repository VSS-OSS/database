INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
    'HIS.Desktop.Plugins.MedicineSaleBill.SaveSignPrintAutoExport',
    '0',
    'Bật nút "Lưu ký + In", tự động thực xuất sau khi phát hành và hoàn kho khi hủy. Giá trị 1: Bật; giá trị khác 1 hoặc không có key: Tắt, giữ nguyên hành vi hiện tại.',
    '01354',
    ''
FROM DUAL
WHERE NOT EXISTS
(
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'HIS.Desktop.Plugins.MedicineSaleBill.SaveSignPrintAutoExport'
);
COMMIT;