INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_SERE_SERV.BED_TEMP_EXAM_SERVICE_CODE', '',
'Mã dịch vụ khám được tự kê thay tiền giường khi đợt điều trị nội trú ≤ 4 giờ hoặc bệnh nhân vào thẳng khoa cấp cứu dưới 4 giờ. Trống → khi cần kê công khám, kết thúc điều trị bị dừng với thông báo thiếu cấu hình.', '01418',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERE_SERV.BED_TEMP_EXAM_SERVICE_CODE');
COMMIT;