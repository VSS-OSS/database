INSERT INTO HIS_CONFIG(KEY,DEFAULT_VALUE,DESCRIPTION,CONFIG_CODE,MODULE_LINKS)
SELECT
    'HIS.Desktop.Plugins.ExamServiceReqExecute.IsAutoFillInformationAndIcdExam',
    '',
    'Cấu hình tự động lấy thông tin bệnh nhân và ICD từ phiếu khám chính sang phiếu khám phụ.' || CHR(13) || CHR(10) ||
    '1: Có — hệ thống tự động lấy thông tin bệnh nhân và ICD từ khám chính sang khám phụ.' || CHR(13) || CHR(10) ||
    'Khác 1 hoặc để trống: Không tự động lấy thông tin.',
    '01297',
    ''
FROM DUAL
WHERE NOT EXISTS(SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ExamServiceReqExecute.IsAutoFillInformationAndIcdExam');
COMMIT;