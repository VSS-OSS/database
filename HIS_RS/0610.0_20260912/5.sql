INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
'HIS.Desktop.Plugins.IsPrintTemBarcodeBartender',
'0',
'Bật cơ chế in tem barcode xét nghiệm trực tiếp qua BarTender ở 2 màn hình.' || CHR(13) || CHR(10) ||
'Giá trị: 1 = Bật in tem barcode trực tiếp qua BarTender.' || CHR(13) || CHR(10) ||
'Khác 1 hoặc không khai báo = Tắt (mặc định).',
'01399',
NULL
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'HIS.Desktop.Plugins.IsPrintTemBarcodeBartender'
);
COMMIT;