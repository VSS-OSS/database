select * from his_config order by id desc;INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_TREATMENT.EMERGENCY_IN_PATIENT_HOURS', NULL,
'Số giờ lưu phòng Cấp cứu để hệ thống TỰ ĐỘNG chuyển bệnh nhân sang diện điều trị Nội trú (Thông tư 39/BYT).' || CHR(13) || CHR(10) ||
'- Khai một số nguyên lớn hơn 0 (bệnh viện áp dụng khai 4): Bật. Bệnh nhân được tiếp đón vào phòng có đánh dấu Cấp cứu,' || CHR(13) || CHR(10) ||
'     lưu đủ số giờ này tính từ giờ tiếp đón thì hệ thống tự thêm dòng Đối tượng điều trị diện Nội trú,' || CHR(13) || CHR(10) ||
'     kế thừa đầy đủ thông tin đối tượng và thẻ BHYT của dòng diện Khám, giữ nguyên khoa Cấp cứu,' || CHR(13) || CHR(10) ||
'     KHÔNG qua thủ tục Nhập viện và KHÔNG cần bác sĩ xác nhận. Từ đó bệnh nhân kê được giường ngay tại phòng Cấp cứu,' || CHR(13) || CHR(10) ||
'     in được bảng kê chi phí nội trú và làm ra viện ngay tại Cấp cứu.' || CHR(13) || CHR(10) ||
'     Ngày vào nội trú ghi bằng giờ tiếp đón; lý do vào nội trú ghi mã 01 "Nhập viện điều trị nội trú".' || CHR(13) || CHR(10) ||
'     Tiền công khám chuyển sang bệnh nhân tự trả 100% theo giá dịch vụ (BHYT không thanh toán), áp dụng cho cả' || CHR(13) || CHR(10) ||
'     bệnh nhân BHYT lẫn bệnh nhân dịch vụ. Dữ liệu XML không đẩy dòng công khám.' || CHR(13) || CHR(10) ||
'- Để trống hoặc nhỏ hơn hoặc bằng 0: Tắt hoàn toàn, hệ thống chạy như hiện tại, màn hình giữ nguyên không hiện thêm gì.' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'Điều kiện khi bật:' || CHR(13) || CHR(10) ||
'- Phải khai kèm khóa MOS.HIS_TREATMENT.EMERGENCY_EXAM_PATIENT_TYPE_CODE' || CHR(13) || CHR(10) ||
'- Danh mục Lý do vào nội trú phải có mã 01' || CHR(13) || CHR(10) ||
'- Khoa chứa phòng Cấp cứu phải được khai cho phép diện điều trị Nội trú' || CHR(13) || CHR(10) ||
'- Tệp cấu hình dịch vụ API phải khai khóa MOS.API.Scheduler.EmergencyInPatientJob (đơn vị mili giây, đề xuất 60000)' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'Lưu ý: bệnh nhân đã chuyển sang diện Nội trú thì bắt buộc phải chọn Kết quả điều trị khi ra viện,' || CHR(13) || CHR(10) ||
'khác với bệnh nhân diện Khám trước đây được bỏ qua trường này.' || CHR(13) || CHR(10) ||
'Lưu ý: khai xong phải nạp lại cấu hình MOS thì khóa mới có hiệu lực.',
'01504',
'HIS.Desktop.Plugins.ExamServiceReqExecute,HIS.Desktop.Plugins.Register,HIS.Desktop.Plugins.RegisterV2,HIS.Desktop.Plugins.Hospitalize,HIS.Desktop.Plugins.BedAssign,HIS.Desktop.Plugins.Bordereau'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TREATMENT.EMERGENCY_IN_PATIENT_HOURS');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_TREATMENT.EMERGENCY_EXAM_PATIENT_TYPE_CODE', NULL,
'Mã đối tượng thanh toán áp cho dòng công khám khi bệnh nhân lưu Cấp cứu đủ giờ và được chuyển sang diện Nội trú.' || CHR(13) || CHR(10) ||
'Khai đúng mã trong danh mục Đối tượng thanh toán của bệnh viện (bệnh viện áp dụng khai 03 - Dịch vụ).' || CHR(13) || CHR(10) ||
'- Để trống hoặc khai mã không có trong danh mục: tiến trình tự động chuyển diện sẽ dừng và ghi nhật ký cảnh báo,' || CHR(13) || CHR(10) ||
'     bệnh nhân vẫn giữ nguyên diện Khám.' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'Phần mềm không cố định sẵn mã đối tượng nào vì danh mục Đối tượng thanh toán do từng bệnh viện tự khai báo.' || CHR(13) || CHR(10) ||
'Khi người dùng sửa giờ tiếp đón làm bệnh nhân tụt xuống dưới mốc giờ, hệ thống hoàn nguyên đối tượng thanh toán' || CHR(13) || CHR(10) ||
'của dòng công khám về đối tượng của dòng diện Khám liền trước, không dùng mã khai ở khóa này.' || CHR(13) || CHR(10) ||
CHR(13) || CHR(10) ||
'Khóa này chỉ có tác dụng khi khóa MOS.HIS_TREATMENT.EMERGENCY_IN_PATIENT_HOURS đang bật.' || CHR(13) || CHR(10) ||
'Lưu ý: khai xong phải nạp lại cấu hình MOS thì khóa mới có hiệu lực.',
'01505',
'HIS.Desktop.Plugins.ExamServiceReqExecute,HIS.Desktop.Plugins.Bordereau'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TREATMENT.EMERGENCY_EXAM_PATIENT_TYPE_CODE');
COMMIT;
