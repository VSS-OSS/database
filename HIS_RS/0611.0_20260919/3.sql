UPDATE HIS_CONFIG
SET DESCRIPTION = 'Cấu hình khai báo thông tin kết nối hệ thống tiền kiểm lỗi XML giám định.
Đồng thời là công tắc bật/tắt toàn bộ chức năng: không khai báo hoặc khai báo thiếu thành phần bắt buộc thì chức năng ở trạng thái tắt.
Giá trị gồm nhiều đoạn ngăn nhau bởi dấu chấm phẩy; trong mỗi đoạn các thành phần ngăn nhau bởi dấu gạch đứng.
Đoạn thứ nhất là thông tin kết nối, có dạng: <địa chỉ gốc>|<hạn mức một lượt gọi>|<thời gian giám định tối thiểu>|<khoảng chờ sau khi gửi>|<hạn giữ trạng thái chưa có kết quả>|<khoảng nghỉ giữa hai lượt tra>
Địa chỉ gốc bắt buộc. Năm thành phần sau tùy chọn, đơn vị giây, để trống thì lấy mặc định: 15 | 300 | 30 | 86400 | 0
Đoạn thứ hai trở đi là tài khoản theo cơ sở khám chữa bệnh, mỗi cơ sở khai một đoạn, luôn đúng ba thành phần: <mã cơ sở KCB>|<tài khoản>|<mật khẩu>
Phải khai ít nhất một cơ sở khám chữa bệnh. Hồ sơ thuộc cơ sở không có trong danh sách thì không được tiền kiểm.
Địa chỉ gốc bắt buộc dùng giao thức https. Khai báo http sẽ coi là cấu hình không hợp lệ và chức năng ở trạng thái tắt.
Tài khoản và mật khẩu không được chứa ký tự | và ký tự ; vì sẽ làm sai việc tách thành phần.
Ví dụ: https://api-mdinsight.example.vn|15|300|30|86400|0;01402|username1|password1;01353|username2|password2'
WHERE KEY = 'HIS.MDINSIGHT.CONNECTION_INFO';
