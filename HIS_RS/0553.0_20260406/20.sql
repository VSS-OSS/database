INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.AssignService.HighPriorityRoomCodes', '',
'Danh sách mã phòng mặc định tích ưu tiên và cấp cứu khi chỉ định dịch vụ phân cách nhau bởi dấu |', '01277',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignService.HighPriorityRoomCodes');
COMMIT;