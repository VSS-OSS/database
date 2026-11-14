-- Cấu hình kết nối tiền kiểm lỗi XML giám định (MDInsight)
INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.MDINSIGHT.CONNECTION_INFO', '',
'Cấu hình khai báo thông tin kết nối hệ thống tiền kiểm lỗi XML giám định, khai báo riêng theo từng chi nhánh.'|| CHR(13) || CHR(10) ||
'Đồng thời là công tắc bật/tắt toàn bộ chức năng: không khai báo hoặc khai báo thiếu thành phần bắt buộc thì chức năng ở trạng thái tắt.'|| CHR(13) || CHR(10) ||
'Giá trị khai báo có dạng <địa chỉ gốc>|<tài khoản>|<mật khẩu>|<hạn mức một lượt gọi>|<thời gian giám định tối thiểu>|<khoảng chờ sau khi gửi>|<hạn giữ trạng thái chưa có kết quả>|<khoảng nghỉ giữa hai lượt tra>' || CHR(13) || CHR(10) ||
'Ba thành phần đầu bắt buộc. Năm thành phần sau tùy chọn, đơn vị giây, để trống thì lấy mặc định: 15 | 300 | 30 | 86400 | 0' || CHR(13) || CHR(10) ||
'Địa chỉ gốc bắt buộc dùng giao thức https. Khai báo http sẽ coi là cấu hình không hợp lệ và chức năng ở trạng thái tắt.' || CHR(13) || CHR(10) ||
'Mật khẩu không được chứa ký tự | vì sẽ làm sai việc tách thành phần.' || CHR(13) || CHR(10) ||
'Ví dụ: https://api-mdinsight.example.vn|username|password|15|300|30|86400|0', '01402',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.MDINSIGHT.CONNECTION_INFO');
COMMIT;
