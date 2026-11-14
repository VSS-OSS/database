INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.Tracking.AssignToOwnTrackingOption',
       '',
       '',
       'Y lệnh thuốc, vật tư, dịch vụ kỹ thuật chỉ được đưa vào tờ điều trị do chính người chỉ định tạo (người tạo tờ điều trị).' || CHR(13) || CHR(10) ||
       '- 1: Cảnh báo. Màn kê đơn/chỉ định chỉ tự chọn sẵn tờ điều trị của người chỉ định trong ngày y lệnh. Khi lưu y lệnh vào tờ của người khác, hoặc người chỉ định chưa có tờ điều trị ngày y lệnh, hỏi có tiếp tục không. Màn Tạo/Sửa tờ điều trị không tự tích y lệnh do người khác chỉ định; tích tay thì hỏi khi lưu.' || CHR(13) || CHR(10) ||
       '- 2: Chặn. Như 1 nhưng không cho lưu; màn Tạo/Sửa tờ điều trị không cho tích y lệnh do người khác chỉ định.' || CHR(13) || CHR(10) ||
       '- Khác 1, 2 hoặc để trống: Không kiểm tra (như cũ).',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.AssignPrescriptionPK,HIS.Desktop.Plugins.AssignPrescriptionYHCT,HIS.Desktop.Plugins.AssignPrescriptionCLS,HIS.Desktop.Plugins.AssignPrescriptionKidney,HIS.Desktop.Plugins.AssignService,HIS.Desktop.Plugins.AssignPaan,HIS.Desktop.Plugins.TrackingCreate',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Tracking.AssignToOwnTrackingOption');
COMMIT;