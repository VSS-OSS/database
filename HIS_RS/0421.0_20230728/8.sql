INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.HIS_SERVICE_REQ.TEST_START_TIME_OPTION', '1', 
'Cấu hình tùy chọn thời gian bắt đầu của y lệnh theo thời gian của mẫu xét nghiệm.'|| CHR(13) || CHR(10) ||
'- Giá trị 1: Lấy theo thời gian lấy mẫu (SAMPLE_TIME)' || CHR(13) || CHR(10) ||
'- Giá trị 2: Lấy theo thời gian tiếp nhận mẫu (RECEIVE_SAMPLE_TIME)' || CHR(13) || CHR(10) ||
'- Khác 1, 2: Theo thời điểm xác nhận lấy mẫu (UpdateSpecimen).', '01061',  'HIS.Desktop.Plugins.ConnectionTest'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERVICE_REQ.TEST_START_TIME_OPTION');
