INSERT INTO HIS_CONFIG
    (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
    'HIS.Desktop.Plugins.RegisterV2.IsCheckHeinByCccdWithoutPatientType',
    '',
    '',
    'Bật: quét CCCD / VNeID là gọi API cổng BHXH ngay, kể cả khi đối tượng đang chọn là Viện phí → có thẻ thì nạp dữ liệu vào vùng BHYT và tự chuyển đối tượng sang BHYT; không có thẻ hoặc cổng lỗi thì giữ nguyên đối tượng. Đổi lại mỗi lần quét CCCD ở Tiếp đón 2 phát sinh thêm 1 lượt gọi cổng.' || CHR(13) || CHR(10) ||
    'Tắt (mặc định): giữ nguyên luồng cũ — chỉ tra cứu cổng khi đối tượng đang chọn là BHYT; ca tiếp đón bệnh nhân mới bằng CCCD/VNeID với đối tượng Viện phí không tự chuyển',
    '01368',
    'HIS.Desktop.Plugins.RegisterV2'
FROM DUAL
WHERE NOT EXISTS
(
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'HIS.Desktop.Plugins.RegisterV2.IsCheckHeinByCccdWithoutPatientType'
);

COMMIT;
