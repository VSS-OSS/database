INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_SERVICE_REQ.IS_MOVING_TO_EXECUTE_ROOM_BY_USE_TIME', '',
'Danh sách y lệnh của phòng xử lý được lấy theo thời gian dự trù' || CHR(13) || CHR(10) ||
'1: Lọc theo thời gian dự trù nhưng dự trù sau thời điểm bật key' || CHR(13) || CHR(10) ||
'2: Lọc theo thời gian dự trù không theo mốc thời điểm bật key' || CHR(13) || CHR(10) ||
'Khác 1,2: tắt', '01422', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERVICE_REQ.IS_MOVING_TO_EXECUTE_ROOM_BY_USE_TIME');