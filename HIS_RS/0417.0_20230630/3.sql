UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình tùy chọn kiểm tra theo "Phác đồ"'|| CHR(13) || CHR(10) ||
'- 1: Có kiểm tra dịch vụ được chỉ định có nằm trong danh sách đã được cấu hình tương ứng với ICD của bệnh nhân hay không. Nếu tồn tại dịch vụ không được cấu hình thì hiển thị thông báo và không cho lưu.'|| CHR(13) || CHR(10) ||
'- 2: Có kiểm tra, nhưng chỉ hiển thị cảnh báo'|| CHR(13) || CHR(10) ||
'- 3: Kiểm và hiển thị các chẩn đoán phù hợp để người dùng chọn bổ sung vào thông tin chẩn đoán của y lệnh'|| CHR(13) || CHR(10) ||
'- 4: Kiểm tra và chỉ hiển thị các chẩn đoán được thiết lập phác đồ chỉ định (không hiển thị các phác đồ “chống chỉ định”) để người dùng chọn bổ sung vào thông tin chẩn đoán của y lệnh'|| CHR(13) || CHR(10) ||
'- 5: Kiểm tra và chỉ hiển thị các chẩn đoán được thiết lập phác đồ chỉ định (không hiển thị các phác đồ “chống chỉ định”) để người dùng chọn bổ sung vào thông tin chẩn đoán của y lệnh, cho phép người dùng bỏ qua.'|| CHR(13) || CHR(10) ||
'- Giá trị khác: Không kiểm tra'
Where  KEY = 'HIS.HIS_ICD_SERVICE.HAS_CHECK';