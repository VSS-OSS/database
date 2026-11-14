INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.RegisterV2.RoomCounterOption', '', 
'Cấu hình đếm số lượng bệnh nhân trong danh sách phòng khám khi chọn phòng ở Tiếp đón 2'|| CHR(13) || CHR(10) ||
'1: Có đếm số không nợ viện phí và đếm số khám Sáng, Chiều', '01162',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.RegisterV2.RoomCounterOption');
COMMIT;