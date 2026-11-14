WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.TreatmentFinish.EnableCheckboxCreateOutPatientMediRecord', '0', '1: Enable checkbox "Tạo BA ngoại trú" trong trường hợp xử trí kết thúc điều trị hoặc sửa thông tin hồ sơ điều trị. 0: Disable', 'HIS.Desktop.Plugins.ExamServiceReqExecute,HIS.Desktop.Plugins.AssignPrescriptionPK');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.TreatmentFinish.DefaultCheckedCheckboxCreateOutPatientMediRecord', '0', '1: Mặc định check checkbox "Tạo BA ngoại trú" ở màn hình xử lý khám trong trường hợp xử trí kết thúc điều trị. 0: Không mặc định check', 'HIS.Desktop.Plugins.ExamServiceReqExecute,HIS.Desktop.Plugins.AssignPrescriptionPK');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('HIS.HIS_PATIENT.PATIENT_CODE_OPTION', '0', '0: Cấp mã tự tăng liên tục. 1: Cấp mã bệnh nhân theo dạng: 00XXNNNNNN, trong đó: XX là 2 số cuối của năm tạo hồ sơ bệnh nhân, NNNNNN là số tự tăng');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('HIS.HIS_TREATMENT.TREATMENT_CODE_OPTION', '0', '0: Cấp mã tự tăng liên tục. 1: Cấp mã bệnh nhân theo dạng: 0000XXNNNNNN, trong đó: XX là 2 số cuối của năm tạo hồ sơ điều trị, NNNNNN là số tự tăng');


INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_SERVICE_REQ.AUTO_STORE_OUTPATIENT_MEDI_RECORD_AFTER_CREATING', '0', '1: Tự động lưu trữ bệnh án sau khi tạo. Tủ bệnh án sẽ căn cứ theo  tủ bệnh án được cấu hình trong chương trình tương ứng với bệnh án đó', 'HIS.Desktop.Plugins.ExamServiceReqExecute,HIS.Desktop.Plugins.AssignPrescriptionPK');
