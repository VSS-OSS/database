INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
'MOS.HIS_EXP_MEST.AGGR_EXAM_BY_TREATMENT.CHECK_PRESCRIPTION_SIGNED',
'0',
'Kiểm tra đơn thuốc đã được ký số thành công khi tổng hợp và cấp số thứ tự phát thuốc tại nhà thuốc.' || CHR(13) || CHR(10) ||
'Giá trị: 1 = Kiểm tra đơn thuốc đã được ký số; nếu chưa ký thì chặn.' || CHR(13) || CHR(10) ||
'Khác 1 hoặc không khai báo = Không kiểm tra.',
'01390',
NULL
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'MOS.HIS_EXP_MEST.AGGR_EXAM_BY_TREATMENT.CHECK_PRESCRIPTION_SIGNED'
);

COMMIT;