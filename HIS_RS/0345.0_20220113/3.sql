
INSERT INTO HIS_CONFIG (KEY, DESCRIPTION) VALUES ('HIS.Desktop.Plugins.AssignService.IsNotAutoChoosingServiceWhenSearch',
'Không tự động chọn dịch vụ trong trường hợp tìm kiếm chỉ ra 1 kết quả' || CHR(13) || CHR(10) ||
'1: Không tự động tích chọn dịch vụ nếu tìm kiếm chỉ ra 1 kết quả.' || CHR(13) || CHR(10) ||
'Khác 1: Tự động chọn dịch vụ nếu tìm kiếm chỉ ra 1 kết quả');

INSERT INTO HIS_CONFIG (KEY, DESCRIPTION) VALUES ('HIS.Desktop.Plugins.SurgServiceReqExecute.IsRequiredPtttExecuteRole',
'Cấu hình bắt buộc nhập “kíp thực hiện” ở màn hình Xử lý phẫu thuật, thủ thuật' || CHR(13) || CHR(10) ||
'-1: Bắt buộc' || CHR(13) || CHR(10) ||
'-khác 1: không bắt buộc');

COMMIT;
