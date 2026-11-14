INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_TREATMENT.UNABLE_TO_FINISH_AFTER_TIME_OPTION', '',
'Cấu hình giới hạn thời gian cho phép kết thúc điều trị, Giá trị có dạng <Loại thiết lập>|<Số giờ giới hạn>'|| CHR(13) || CHR(10) ||
'- <Loại thiết lập> = 1: (Thời gian hiện tại) - (Thời gian ra viện) không lớn hơn số giờ giới hạn' || CHR(13) || CHR(10) ||
'       Khác 1: Không áp dụng cấu hình này' || CHR(13) || CHR(10) ||
'- <Số giờ giới hạn>: Thời gian giới hạn được thiết lập (Tính theo giờ)', '01232',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TREATMENT.UNABLE_TO_FINISH_AFTER_TIME_OPTION');
COMMIT;