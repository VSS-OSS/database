INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
    'HIS.REGISTERV2.PRINT_MERGED_EXAM_SERVICE',
    '0',
    'Cấu hình bật/tắt tính năng in gộp dịch vụ khám tại Tiếp đón 2.' || CHR(13) || CHR(10) ||
    '1: Bật tính năng in gộp dịch vụ khám.' || CHR(13) || CHR(10) ||
    'Khác 1 hoặc để trống: Tắt tính năng, không hiển thị mục menu in gộp dịch vụ khám.' || CHR(13) || CHR(10) ||
    'Lưu ý: Chỉ cấu hình giá trị 1 cho các viện có nhu cầu sử dụng tính năng này.',
    '01304',
    ''
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'HIS.REGISTERV2.PRINT_MERGED_EXAM_SERVICE'
);
COMMIT;