INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
    'MOS.HIS_DESKTOP_PLUGINS_REGISTERV2.KEEP_CONTACT_ADDRESS_ON_BHYT_CHECK',
    '0',
    'Cấu hình giữ địa chỉ liên hệ đã nhập trên form Tiếp đón 2 khi cập nhật thông tin bệnh nhân theo cổng BHYT.' || CHR(13) || CHR(10) ||
    '1: Giữ lại địa chỉ liên hệ gồm Tỉnh/Huyện/Xã/Địa chỉ đã nhập, không ghi đè theo dữ liệu từ cổng BHYT.' || CHR(13) || CHR(10) ||
    'Khác 1 hoặc để trống: Không giữ địa chỉ liên hệ; hệ thống xử lý theo luồng mặc định.',
    '01303',
    'HIS.Desktop.Plugins.RegisterV2'
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'MOS.HIS_DESKTOP_PLUGINS_REGISTERV2.KEEP_CONTACT_ADDRESS_ON_BHYT_CHECK'
);

COMMIT;