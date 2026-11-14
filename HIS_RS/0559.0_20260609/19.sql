INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.SurgServiceReqExecute.WarningUsedTimeAttachedGreaterProcessingTimeOption', '',
'Mô tả:  Tùy chọn cảnh báo khi thời gian thực hiện dịch vụ đi kèm lớn hơn thời gian xử lý dịch vụ phẫu thuật thủ thuật'|| CHR(13) || CHR(10) ||
'1: Chặn' || CHR(13) || CHR(10) ||
'2:  Cảnh báo, vẫn cho lưu' || CHR(13) || CHR(10) ||
'Khác: Không cảnh báo', '01307',  'HIS.Desktop.Plugins.SurgServiceReqExecute'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.SurgServiceReqExecute.WarningUsedTimeAttachedGreaterProcessingTimeOption');
COMMIT;