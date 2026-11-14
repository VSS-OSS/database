INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
'MOS.HIS_EXP_MEST.AGGR_EXAM_BY_TREATMENT.SKIP_CHECK_TREATMENT_PAUSE',
'0',
'Bỏ kiểm tra điều kiện hồ sơ đã kết thúc điều trị tại phòng khám khi tổng hợp và cấp số thứ tự phát thuốc tại nhà thuốc.' || CHR(13) || CHR(10) ||
'Giá trị: 1 = Bỏ kiểm tra điều kiện kết thúc hồ sơ tại phòng khám khi cấp số thứ tự phát thuốc.' || CHR(13) || CHR(10) ||
'Khác 1 hoặc không khai báo = Vẫn kiểm tra như hành vi hiện tại.',
'01389',
NULL
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'MOS.HIS_EXP_MEST.AGGR_EXAM_BY_TREATMENT.SKIP_CHECK_TREATMENT_PAUSE'
);

COMMIT;