
INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.TreatmentFinish.WarnNotRequiredCompleteHasNoSample', '', 
'1: Cảnh báo khi Kết thúc điều trị trong trường hợp tồn tại y lệnh xét nghiệm được tích không bắt buộc hoàn thành mà y lệnh này chưa được lấy mẫu'|| CHR(13) || CHR(10) ||
'Khác 1: Không cảnh báo', '01163',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.TreatmentFinish.WarnNotRequiredCompleteHasNoSample');
COMMIT;