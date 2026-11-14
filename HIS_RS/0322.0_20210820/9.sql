INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) 
VALUES ('HIS.Desktop.Plugins.ServiceExecute.StartTimeOption', '1', 'Tùy chọn mặc định lấy thời gian bắt đầu khi xử lý dịch vụ cls:' || CHR(13) || CHR(10) ||
'1 - Lấy thời gian y lệnh.' || CHR(13) || CHR(10) ||
'2 - Lấy thời gian bắt đầu xử lý y lệnh.' || CHR(13) || CHR(10) ||
'3 - Lấy thời gian hiện tại', ',HIS.Desktop.Plugins.ServiceExecute,');

UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình tự động điền mặc định thông tin "Tên BHYT", "Quy cách đóng gói", "Nồng độ, hàm lượng", "Số đăng ký", "Hoạt chất", "Dạng bào chế" từ danh mục loại thuốc khi tạo/sửa thầu và nhập thuốc/vật tư hay không' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'-1: Tự động mặc định điền' || CHR(13) || CHR(10) || '-0: Không tự động mặc định điền'
WHERE KEY = 'MOS.HIS_MEDICINE.IS_SET_BHYT_INFO_FROM_TYPE_BY_DEFAULT';

COMMIT;

