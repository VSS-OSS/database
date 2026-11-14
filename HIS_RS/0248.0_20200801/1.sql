WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.Register.IsAutoShowTransferFormInCaseOfAppointment', '0', '1: Tự động hiển thị màn hình nhập thông tin chuyển tuyến trong trường hợp bệnh nhân có nhập loại đúng tuyến là "Hẹn khám". 0: Không tự động.', 'HIS.Desktop.Plugins.RegisterV2');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_TREATMENT.MAX_OF_APPOINTMENT_DAYS', NULL, 'Cấu hình số ngày hẹn khám tối đa tính từ thời điểm kết thúc khám', 'HIS.Desktop.Plugins.TreatmentFinish,HIS.Desktop.Plugins.ExamServiceReqExecute,HIS.Desktop.Plugins.AssignPrescriptionPK');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_TREATMENT.WARNING_OPTION_WHEN_EXCEEDING_MAX_OF_APPOINTMENT_DAYS', '1','Tùy chọn xử lý trong trường hợp vượt quá số ngày hẹn khám. 1: Cảnh báo. 2: Chặn, không cho xử trí', 'HIS.Desktop.Plugins.TreatmentFinish,HIS.Desktop.Plugins.ExamServiceReqExecute,HIS.Desktop.Plugins.AssignPrescriptionPK');

commit;