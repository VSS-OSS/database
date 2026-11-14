INSERT INTO HIS_CONFIG
(
    KEY,
    DEFAULT_VALUE,
    DESCRIPTION,
    CONFIG_CODE,
    MODULE_LINKS
)
SELECT
    'MOS.SMS.FNS_CONFIG',
    '',
    'Cấu hình thông tin kết nối FNS ZNS (FTP).' || CHR(13) || CHR(10) ||
    'Định dạng key-value, các cặp giá trị cách nhau bằng dấu |.' || CHR(13) || CHR(10) ||
    'Format: APP_ID=abc123|SECRET=xyz789|BASE_URL=https://api-fns.fpt.work' || CHR(13) || CHR(10) ||
    'Chỉ đọc cấu hình này khi ZALO_ENABLE = 2.' || CHR(13) || CHR(10) ||
    'BASE_URL có thể cấu hình hoặc bỏ trống; nếu bỏ trống hệ thống dùng mặc định https://api-fns.fpt.work.',
    '01302',
    ''
FROM DUAL
WHERE NOT EXISTS
(
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'MOS.SMS.FNS_CONFIG'
);
COMMIT;