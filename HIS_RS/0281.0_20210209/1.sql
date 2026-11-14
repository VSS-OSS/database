INSERT INTO HIS_CONFIG (KEY, DESCRIPTION, DEFAULT_VALUE, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.TreatmentFinish.RequiredTreatmentMethodOption', 'Tùy chọn bắt buộc nhập "Phương pháp điều trị" khi kết thúc điều trị.'|| CHR(13) || CHR(10) || 
'- 1: Bắt buộc nhập "Phương pháp điều trị" khi "Loại ra viện" là "Ra viện", "Xin ra viện", "Hẹn khám", "Chuyển viện", "Cấp toa cho về"'|| CHR(13) || CHR(10) || 
'- Giá trị khác: Không bắt buộc nhập','0', 'HIS.Desktop.Plugins.TreatmentFinish');

INSERT INTO HIS_CONFIG (KEY, DESCRIPTION, DEFAULT_VALUE, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.TransactionBill.AutoSelectAccountBookIfHasOne', 
'- 1: Tự động chọn sổ khi thanh toán nếu người dùng chỉ có 1 sổ còn hiệu lực'|| CHR(13) || CHR(10) || 
'- Giá trị khác: Không tự động chọn','0', 'HIS.Desktop.Plugins.TransactionBill');

commit;