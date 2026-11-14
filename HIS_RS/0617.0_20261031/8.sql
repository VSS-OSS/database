INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
'MOS.HIS_TREATMENT.IS_ISSUE_RECEPTION_NUM_ORDER',
'0',
'Cấp số thứ tự tiếp đón theo phòng tiếp đón khi lưu tiếp đón. 1: cấp theo dải số của phòng tiếp đón đang làm việc (Mã dải số, Số bắt đầu ở danh mục Phòng tiếp đón), đếm lại mỗi ngày. Khác 1: không cấp. Nên bật hoặc tắt vào đầu ngày làm việc.',
'01488',
'HIS.Desktop.Plugins.HisReceptionRoom,HIS.Desktop.Plugins.RegisterV2,HIS.Desktop.Plugins.RegisterExamKiosk'
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'MOS.HIS_TREATMENT.IS_ISSUE_RECEPTION_NUM_ORDER'
);
COMMIT;
