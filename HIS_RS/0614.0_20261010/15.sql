INSERT INTO HIS_CONFIG
    (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
    'MOS.HIS_TREATMENT.FINISH.ALLOW_EDIT_CHRONIC_OPTION',
    '',
    'Cho phép hiển thị và tích / bỏ tích "BN mãn tính" tại màn Kết thúc điều trị, kể cả khi đợt điều trị đã được đánh dấu mãn tính. Bỏ tích thì khi lưu: bỏ cờ mãn tính của đợt (giữ nguyên dấu mãn tính của bệnh nhân), và nếu bật MOS.HIS_TREATMENT.FINISH.CHRONIC_CHANGE_TREATMENT_TYPE_OPTION thì thu hồi dòng diện điều trị ngoại trú do mãn tính sinh. 1: bật; khác 1 hoặc để trống: tắt (giữ nguyên hành vi cũ). Mặc định: tắt.',
    '01456',
    'HIS.Desktop.Plugins.TreatmentFinish'
FROM DUAL
WHERE NOT EXISTS
(
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'MOS.HIS_TREATMENT.FINISH.ALLOW_EDIT_CHRONIC_OPTION'
);
COMMIT;