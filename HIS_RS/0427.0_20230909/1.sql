INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.HisTrackingList.AutoDeleteEmrDocumentWhenEditOrDeleteTracking', '', 
'Tùy chọn cảnh báo xóa văn bản đã ký khi sửa hoặc xóa tờ điều trị'|| CHR(13) || CHR(10) ||
'- 1: Cảnh báo và tự động xóa văn bản ký ' || CHR(13) || CHR(10) ||
'- khác 1: Không cảnh báo và không tự động xóa văn bản đã ký', '01066',  'HIS.Desktop.Plugins.HisTrackingList'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.HisTrackingList.AutoDeleteEmrDocumentWhenEditOrDeleteTracking');
