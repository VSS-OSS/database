INSERT INTO HIS_CONFIG (KEY, DESCRIPTION) VALUES ('HIS.Desktop.Plugins.IsCheckDepartmentInTimeWhenPresOrAssign',
'Chặn không cho phép chỉ định, kê đơn nếu thời gian y lệnh không nằm trong khoảng thời gian bệnh nhân hiện diện tại khoa' || CHR(13) || CHR(10) ||
'- 1- Chặn' || CHR(13) || CHR(10) ||
'- Khác 1 - Không chặn');

INSERT INTO HIS_CONFIG (KEY, DESCRIPTION) VALUES ('HIS.Desktop.Plugins.Library.Bordereau.MergeServiceNotHein',
'Cấu hình gộp dịch vụ không có đối tượng thanh toán là bhyt vào bảng có thông tin bhyt' || CHR(13) || CHR(10) ||
'- 1: Có gộp' || CHR(13) || CHR(10) ||
'- khác 1: Tách bảng');

UPDATE HIS_CONFIG SET 
DESCRIPTION = 'Cấu hình bắt buộc nhập “kíp thực hiện” ở màn hình Xử lý phẫu thuật, thủ thuật' || CHR(13) || CHR(10) ||
'- 1: Không bắt buộc' || CHR(13) || CHR(10) ||
'- Khác 1: Bắt buộc'
WHERE
KEY = 'HIS.Desktop.Plugins.SurgServiceReqExecute.IsRequiredPtttExecuteRole';

COMMIT;