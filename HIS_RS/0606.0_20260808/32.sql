-- 1. Thông tin đấu nối hệ tiền giám định
INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.TIEN_GIAM_DINH.CONNECTION_INFO', '',
'Đấu nối - viện đã kết nối hệ tiền giám định chưa.' || CHR(13) || CHR(10) ||
'Khai báo theo dạng: BaseURL | token |[timeout] - các thành phần ngăn bởi dấu |' || CHR(13) || CHR(10) ||
'Không khai = chưa đấu nối', '01371',
'HIS.Desktop.Plugins.TreatmentFinish'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.TIEN_GIAM_DINH.CONNECTION_INFO');

-- 2. Bật/tắt kiểm tra và chặn tại màn Kết thúc điều trị
INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.TIEN_GIAM_DINH.TREATMENT_FINISH_ENABLE', '',
'Bật/tắt kiểm tra và chặn tại màn Kết thúc điều trị.' || CHR(13) || CHR(10) ||
'1 = bật' || CHR(13) || CHR(10) ||
'Khác 1 hoặc để trống = tắt (mặc định)', '01372',
'HIS.Desktop.Plugins.TreatmentFinish'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.TIEN_GIAM_DINH.TREATMENT_FINISH_ENABLE');

COMMIT;
