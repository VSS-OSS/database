INSERT INTO HIS_CONFIG
    (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
    'HIS.Desktop.Plugins.HisTreatmentFile.ViewEmrDocument',
    '',
    'Giá trị 1: khi lưu giấy tờ ở màn giấy tờ (Tiếp đón) lưu đồng thời giấy tờ vào EmrDocument (Chi tiết bệnh án) đồng thời mở màn chi tiết bệnh án',
    '01369',
    ''
FROM DUAL
WHERE NOT EXISTS
(
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'HIS.Desktop.Plugins.HisTreatmentFile.ViewEmrDocument'
);
COMMIT;