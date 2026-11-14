INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_TREATMENT.AUTO_CREATE_WHEN_APPOINTMENT', '0', 
'Cấu hình tự động tạo hồ sơ cho đợt khám tiếp theo trong trường hợp bác sỹ kết thúc điều trị chọn loại là "Hẹn khám"' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Tự động tạo hồ sơ' || CHR(13) || CHR(10) ||
'- Khác 1: Không tự động tạo'
, 'HIS.Desktop.Plugins.TreatmentFinish,HIS.Desktop.Plugins.ExamServiceReqExecute,HIS.Desktop.Plugins.AssignPrescriptionYHCT,HIS.Desktop.Plugins.AssignPrescriptionPK');
COMMIT;