INSERT INTO HIS_CONFIG
    (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
    'HIS.Desktop.Plugins.AssignService.IsSeparateSignAndPrint',
    '0',
    'Bật tách chữ ký và in trên popup chọn phiếu tại màn Chỉ định dịch vụ. Giá trị 1: Bật. Giá trị khác 1 hoặc không có key: Tắt, giữ nguyên hành vi hiện tại.',
    '01357',
    ''
FROM DUAL
WHERE NOT EXISTS
(
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'HIS.Desktop.Plugins.AssignService.IsSeparateSignAndPrint'
);

COMMIT;