INSERT INTO HIS_CONFIG (KEY, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.EXP_MEST.AUTO_SET_IS_NOT_TAKEN.PRERIOD_BY_DAY.TIME_OPTION',
'Cấu hình thời gian sử dụng để lọc các phiếu xuất xử lý không lấy'|| CHR(13) || CHR(10) ||
'- 1: Thời gian lấy theo thời gian chỉ định của y lệnh ứng với phiếu xuất(nếu không có thì lấy theo thời gian tạo)' || CHR(13) || CHR(10) ||
'- khác: Lấy theo thời gian tạo phiếu xuất', '01032', ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.EXP_MEST.AUTO_SET_IS_NOT_TAKEN.PRERIOD_BY_DAY.TIME_OPTION');
COMMIT;