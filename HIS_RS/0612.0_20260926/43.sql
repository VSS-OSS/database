INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.EmrToolKit.ConnectionInfo', '', 
TO_CLOB('Thông tin kết nối cổng EMRToolkit - dùng chung cho luồng import bệnh án điện tử và luồng liên thông kết quả cận lâm sàng.') || CHR(13) || CHR(10) ||
'Các tham số là các vị trí phân tách bởi dấu |' || CHR(13) || CHR(10) ||
'Định dạng: BaseUrl|TaiKhoan|MatKhau|IDMauPhieu|SyncTypes|ViewTypes|ScanDayNumber|MaCskcb|TimeoutSecond' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'Vị trí 0 - BaseUrl: BẮT BUỘC. Địa chỉ cổng, bỏ dấu / ở cuối.' || CHR(13) || CHR(10) ||
'Vị trí 1 - TaiKhoan: BẮT BUỘC. Dùng chung cho cả gửi (backend) và tra cứu (frontend).' || CHR(13) || CHR(10) ||
'Vị trí 2 - MatKhau: BẮT BUỘC.' || CHR(13) || CHR(10) ||
'Vị trí 3 - IDMauPhieu: của luồng import bệnh án điện tử sẵn có. Rỗng thì lấy 524. Liên thông cận lâm sàng không dùng vị trí này.' || CHR(13) || CHR(10) ||
'Vị trí 4 - SyncTypes: loại cận lâm sàng được ĐẨY lên cổng, phân tách bởi dấu phẩy. Nhãn: XN, CDHA, TDCN, PTTT. Rỗng thì tiến trình nền không đẩy gì.' || CHR(13) || CHR(10) ||
'Vị trí 5 - ViewTypes: loại cận lâm sàng được XEM/tra cứu trên máy trạm, phân tách bởi dấu phẩy. Rỗng thì ẩn nút EMRToolkit ở màn Xử lý khám và ẩn tab xem kết quả.' || CHR(13) || CHR(10) ||
'Vị trí 6 - ScanDayNumber: số ngày quét ngược theo thời điểm kết thúc điều trị. Rỗng, sai định dạng hoặc <= 0 thì lấy 3 ngày; lớn hơn 90 thì tự kẹp còn 90. BẮT BUỘC có mốc này để tiến trình không quét toàn bộ dữ liệu.' || CHR(13) || CHR(10) ||
'Vị trí 7 - MaCskcb: ghi đè mã cơ sở khám chữa bệnh khi gửi và tra cứu. Rỗng thì lấy theo tài khoản đăng nhập cổng.' || CHR(13) || CHR(10) ||
'Vị trí 8 - TimeoutSecond: thời gian chờ gọi cổng, tính bằng giây. Rỗng thì lấy 120.' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'Thiếu các vị trí phía sau KHÔNG phải lỗi - hệ thống dùng giá trị mặc định.' || CHR(13) || CHR(10) ||
'Loại cận lâm sàng chưa được hỗ trợ trong mã nguồn thì bị bỏ qua kèm ghi log cảnh báo.' || CHR(13) || CHR(10) ||
'Bật thêm loại về sau chỉ cần sửa cấu hình, ví dụ: ...|XN,CDHA|XN,CDHA|3||120' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'--- VÍ DỤ ---' || CHR(13) || CHR(10) ||
'https://emrtoolkit.example.vn|taikhoan|matkhau|524|XN|XN|3||120' || CHR(13) || CHR(10) ||
'   Đẩy và xem kết quả xét nghiệm, quét hồ sơ kết thúc trong 3 ngày gần nhất, chờ cổng tối đa 120 giây.' || CHR(13) || CHR(10) ||
'https://emrtoolkit.example.vn|taikhoan|matkhau|524||XN|3||120' || CHR(13) || CHR(10) ||
'   Chỉ XEM kết quả cơ sở khác chia sẻ, KHÔNG đẩy dữ liệu của viện lên cổng.'
, '01432',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.EmrToolKit.ConnectionInfo');
COMMIT;