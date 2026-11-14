INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.TreatmentFinish.MustChooseSeviceExam.Option', '', 
'- 1: Cảnh báo khi Kết thúc khám, Kết thúc điều trị trong trường hợp tồn tại y lệnh khám mà y lệnh này chưa được chỉ định dịch vụ'|| CHR(13) || CHR(10) ||
'- Khác 1: Không cảnh báo', '01059',  'HIS.Desktop.Plugins.ExamServiceReqExecute, HIS.Desktop.Plugins.AssignPrescriptionPK, HIS.Desktop.Plugins.TreatmentFinish'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.TreatmentFinish.MustChooseSeviceExam.Option');
