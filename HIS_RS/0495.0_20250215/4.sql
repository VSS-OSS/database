INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.HisTrackingList.CheckServiceReqWhenDeleteTracking', null, 
'Cấu hình chặn hoặc cảnh báo nếu có y lệnh đang gắn với tờ điều trị khi xóa tờ điều trị'|| CHR(13) || CHR(10) ||
'1: Chặn' || CHR(13) || CHR(10) ||
'2: Cảnh báo' || CHR(13) || CHR(10) ||
'Khác 1, 2: Không chặn, cảnh báo', 
'01152',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.HisTrackingList.CheckServiceReqWhenDeleteTracking');

COMMIT;