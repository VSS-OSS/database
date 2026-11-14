INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.TrackingPrint.UsedDayCountingAddPreviousUseDay', '',
'Mô tả: Tùy chọn cộng thêm Số lần sử dụng trước đó khi kê đơn khi đếm số ngày sử dụng thuốc'|| CHR(13) || CHR(10) ||
'1: Có' || CHR(13) || CHR(10) ||
'Giá trị mặc định: Trống', '01318',  'HIS.Desktop.Plugins.HisTrackingList'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.TrackingPrint.UsedDayCountingAddPreviousUseDay');
COMMIT;