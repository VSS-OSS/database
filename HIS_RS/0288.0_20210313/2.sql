UPDATE HIS_CONFIG SET DESCRIPTION = 'Có bắt buộc duyệt mổ (phẫu thuật) hay không'|| CHR(13) || CHR(10) ||
'- 1: Phải duyệt phẫu thuật mới hiển thị ở phòng xử lý PT.'|| CHR(13) || CHR(10) ||
'- Khác 1: Luôn hiển thị ở phòng xử lý, không cần phải lên lịch và duyệt'
WHERE KEY = 'MUST_BE_APPROVED_BEFORE_PROCESS_SURGERY';

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_EXP_MEST.CHECK_UNPAID_PRES_OPTION', '1', 'Tùy chọn kiểm tra không cho duyệt/thực xuất đơn nếu chưa khóa viện phí hoặc chưa đóng đủ tiền'|| CHR(13) || CHR(10) ||
'- 1: Theo loại đơn. Chỉ kiểm tra nếu loại đơn là "Đơn phòng khám"'|| CHR(13) || CHR(10) ||
'- 2: Theo diện điều trị. Chỉ kiểm tra nếu diện điều trị của hồ sơ là "Khám"', 'HIS.Desktop.Plugins.HisExportMestMedicine');