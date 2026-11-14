INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.HIS_SERVICE_REQ.MUST_FINISH_ALL_SERVICES_BEFORE_EXAM_ADDITION', '', 
'Kiểm tra các dịch vụ đã kết thúc hay chưa khi kết thúc khám:'|| CHR(13) || CHR(10) ||
'1: Chặn không cho kết thúc khám nếu các dịch vụ cận lâm sàng,lâm sàng chưa hoàn thành' || CHR(13) || CHR(10) ||
'2: Cảnh báo không cho kết thúc khám nếu các dịch vụ cận lâm sàng,lâm sàng chưa hoàn thành' || CHR(13) || CHR(10) ||
'khác 1, 2 không xử lý gì', '01178',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERVICE_REQ.MUST_FINISH_ALL_SERVICES_BEFORE_EXAM_ADDITION');
COMMIT;