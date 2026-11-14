

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('HIS.EXP_MEST.IN_PRES.AUTO_SET_IS_NOT_TAKEN.PRERIOD_BY_DAY', '', 'Cấu hình khoảng thời gian (tính theo ngày). Cho phép cấu hình 1 phiếu xuất có loại là đơn nội trú chưa kết thúc điều trị và chưa phát sinh biên lai, nếu sau khoảng thời gian này tính theo ngày y lệnh, nếu không được thực xuất thì sẽ bị đánh dấu là "không lấy", trả khả dụng cho kho đồng thời xóa thuốc khỏi bảng kê .');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.HIS_TREATMENT.FINISH.XML2076_FOLDER_PATH', '', 'Thư mục lưu file XML2076 trên server trong trường hợp cấu hình tự động xuất XML.');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.Register.UsingPatientTypeOfPreviousPatient', '0', ('1: Tại màn hình "Tiếp đón 2", mặc định chọn "Đối tượng" theo bệnh nhân trước đó'|| CHR(13) || CHR(10) ||
'Khác 1: Tại màn hình "Tiếp đón 2", không mặc định chọn "Đối tượng" theo bệnh nhân trước đó'), 'HIS.Desktop.Plugins.RegisterV2');

COMMIT;