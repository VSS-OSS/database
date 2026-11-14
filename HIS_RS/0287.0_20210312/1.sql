INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES ('HIS.DESKTOP.HIS_PATIENT_PROGRAM.NOT_HAS_EMR_COVER_TYPE.WARNING_OPTION','0','Tùy chọn cảnh báo bệnh nhân chương trình chưa tạo vỏ bệnh án:'|| CHR(13) || CHR(10) || 
'1 - Cảnh báo sau khi lưu kết thúc điều trị.'|| CHR(13) || CHR(10) ||'0 - Không cảnh báo.'|| CHR(13) || CHR(10) ||'Mặc định 0','HIS.Desktop.Plugins.TreatmentFinish,HIS.Desktop.Plugins.ExamServiceReqExecute,HIS.Desktop.Plugins.AssignPrescriptionPK');

commit;