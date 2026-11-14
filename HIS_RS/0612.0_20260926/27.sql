INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.BedRoomPartial.RequiredDocument', '',
'Số phút thực hiện kiểm tra Loại văn bản cần hoàn thành sau khi nhập viện, tại màn Buồng bệnh. Đơn vị: Phút. Số nguyên lớn hơn 0 = bật kiểm tra; ví dụ 30 = cảnh báo từ phút thứ 30 sau khi bệnh nhân vào khoa. Để trống, không phải số, hoặc nhỏ hơn hoặc bằng 0 = không kiểm tra (mặc định). Phần mềm chỉ hiển thị thông báo nhắc việc, không chặn thao tác nghiệp vụ nào. Thời điểm sửa khóa này là mốc áp dụng: bệnh nhân vào khoa trước mốc đó không bị cảnh báo, để lấy mọi thời điểm thêm giá trị 1 ngăn cách bởi dấu |. Cần tích ít nhất một loại văn bản trên danh mục Loại văn bản thì mới có tác dụng.'
, '01427', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.BedRoomPartial.RequiredDocument');