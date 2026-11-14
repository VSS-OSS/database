INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_SERVICE_REQ.IS_REQUIRED_PTTT_DESCRIPTION_WHEN_FINISH', '',
'Bắt buộc có Mô tả khi kết thúc y lệnh PTTT:' || CHR(13) || CHR(10) ||
    '0 / trống = không kiểm tra;' || CHR(13) || CHR(10) ||
    '1 = bắt buộc với Phẫu thuật và Thủ thuật;' || CHR(13) || CHR(10) ||
    '2 = chỉ bắt buộc với Phẫu thuật', '01421',  'HIS.Desktop.Plugins.SurgServiceReqExecute'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERVICE_REQ.IS_REQUIRED_PTTT_DESCRIPTION_WHEN_FINISH');
COMMIT;
