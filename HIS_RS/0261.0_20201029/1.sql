INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_SERVICE_REQ.AUTO_SET_MAIN_EXAM_WHICH_HOSPITALIZE', '0', 
('- 1: Tự động cập nhật công khám xử trí nhập viện là công khám chính' || CHR(13) || CHR(10) ||
'- Giá trị khác 1: Không tự động cập nhật'), 'HIS.Desktop.Plugins.ExamServiceReqExecute');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_TRANSACTION.DIRECTLY_BILLING_OPTION', '1', 
('Tùy chọn cấu hình đối với chức năng "Thu trực tiếp":'|| CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Cho phép thu trực tiếp với hồ sơ có diện điều trị là khám, điều trị ngoại trú và điều trị nội trú.' || CHR(13) || CHR(10) ||
'- 2: Chỉ cho phép thu trực tiếp với hồ sơ có diện điều trị là "Khám" và chưa kết thúc.'), 'HIS.Desktop.Plugins.Transaction');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_TREATMENT.IS_MANUAL_IN_CODE', '0', 
('- 1: Cho phép nhập số vào viện thay vì phần mềm tự sinh' || CHR(13) || CHR(10) ||
'- Khác 1: Phần mềm tự động sinh số vào viện.'), 'HIS.Desktop.Plugins.BedRoomWithIn');


DELETE HIS_CONFIG WHERE KEY = 'MOS.HIS_SERE_SERV.ALLOW_ASSIGN_PRICE';
DELETE HIS_CONFIG WHERE KEY = 'EXE.ASSING_SERVICE_MERGER.VIEW_MEDICINE_MATERIAL_OUT_OF_STOCK';
DELETE HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescription.OptionDefaultFocusMedicineTabPage';

COMMIT;