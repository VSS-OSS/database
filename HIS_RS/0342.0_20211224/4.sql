INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_SERVICE_REQ.AUTO_SET_MAIN_EXAM_WHICH_FINISH', '0', 
'- 1: Tự động cập nhật công khám xử trí ra viện là công khám chính'|| CHR(13) || CHR(10) ||
'- Giá trị khác 1: Không tự động cập nhật'
, 'HIS.Desktop.Plugins.TreatmentFinish,HIS.Desktop.Plugins.ExamServiceReqExecute,HIS.Desktop.Plugins.AssignPrescriptionPK');
COMMIT;