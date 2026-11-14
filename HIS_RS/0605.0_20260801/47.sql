INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_SERVICE_REQ.ASSIGN_ROOM_PRIORITY_OPTION', '0',
'Cơ chế tự động phân phòng xử lý khi người dùng không tự chọn phòng thực hiện.' || CHR(13) || CHR(10) ||
'0 hoặc để trống: giữ nguyên cơ chế cũ (mặc định)' || CHR(13) || CHR(10) ||
'1: ưu tiên phòng đang có ÍT Y LỆNH CHỜ NHẤT để cân bằng tải, và gom các dịch vụ cùng loại trong một lần chỉ định vào CÙNG MỘT PHÒNG.' || CHR(13) || CHR(10) ||
'Thứ tự ưu tiên khi đặt 1: cùng chi nhánh -> phòng ưu tiên bắt buộc theo cấu hình Phòng chỉ định - Phòng thực hiện -> phòng làm được nhiều dịch vụ nhất trong nhóm -> ít y lệnh chờ nhất -> cùng phòng đang đăng nhập -> cùng khoa.' || CHR(13) || CHR(10) ||
'LƯU Ý: khi đặt 1 thì bắt buộc phải cấu hình MOS.API.Scheduler.RefreshRoomCounterJob trên Web.config của MOS khác 0 (khuyến nghị 60000 = 1 phút), nếu để 0 thì tiến trình làm mới bộ đếm y lệnh chờ không chạy và số liệu sẽ lệch dần.',
'01353', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERVICE_REQ.ASSIGN_ROOM_PRIORITY_OPTION');
COMMIT;