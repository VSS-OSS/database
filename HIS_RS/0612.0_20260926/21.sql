UPDATE HIS_CONFIG
SET DESCRIPTION =
'Chọn nơi ghi nhận thời gian thực hiện dịch vụ khi hệ thống PACS trả kết quả về.' || CHR(13) || CHR(10) ||
'0 hoặc để trống: lấy thời gian của PACS, ghi đè lên thời gian đang có trên HIS. Nếu PACS không gửi thời gian thì vẫn giữ nguyên của HIS. Đây là mặc định, vì API bắt đầu chụp đã tự ghi thời gian bắt đầu bằng giờ hệ thống, nếu để HIS làm chủ thì giờ chụp thật của PACS không vào được.' || CHR(13) || CHR(10) ||
'1: giữ thời gian đang có trên HIS, chỉ nhận thời gian của PACS khi HIS còn để trống. Đặt 1 khi bệnh viện muốn bảo vệ dữ liệu kỹ thuật viên đã nhập tay trên HIS.' || CHR(13) || CHR(10) ||
'Áp dụng cho thời gian bắt đầu, thời gian kết thúc, thời gian đọc kết quả (riêng luồng FHIR) và ghi chú kết quả.' || CHR(13) || CHR(10) ||
'Có tác dụng với luồng nhận kết quả của PACS tích hợp theo chuẩn FHIR và HL7. Không ảnh hưởng PACS Carestream.'
WHERE KEY = 'MOS.PACS.SERVICE_TIME.OPTION'
COMMIT;