INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
'HIS.Desktop.Plugins.HisTrackingList.IsViewTrackingNewestFirst','0',
'Màn Danh sách tờ điều trị: cách hiển thị khung xem các tờ điều trị đang chọn.' || CHR(13) || CHR(10) ||
'1 - hiển thị từ tờ mới nhất đến tờ cũ nhất, mỗi tờ một phần riêng: tờ đã ký hiện văn bản ký mới nhất của đúng tờ đó, tờ chưa ký in riêng tờ đó' || CHR(13) || CHR(10) ||
'Khác 1 hoặc không đặt - như cũ: hiển thị từ tờ cũ nhất đến tờ mới nhất, các tờ chưa ký liền nhau in gộp chung','01473','HIS.Desktop.Plugins.HisTrackingList'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.HisTrackingList.IsViewTrackingNewestFirst');
COMMIT;
