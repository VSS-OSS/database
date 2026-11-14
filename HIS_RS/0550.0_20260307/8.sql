INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.QD_130_BYT.XML2.NGAY_TH_YL_CUA_THUOC_OPTION', '',
'Mô tả: Lấy ngày thực hiện y lệnh của thuốc theo'|| CHR(13) || CHR(10) ||
' - 1. Lấy ngày thực hiện theo thời gian sử dụng theo từng buổi của thuốc' || CHR(13) || CHR(10) ||
' - Khác 1:lấy thời gian dùng USED_TIME, nếu không có thì lấy thời gian bắt đầu START_TIME, nếu không có thì lấy thời gian kết thúc FINISH_TIME, nếu không có thì lấy thời gian y lệnh INTRUCTION_TIME', '01270',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.QD_130_BYT.XML2.NGAY_TH_YL_CUA_THUOC_OPTION');
COMMIT;