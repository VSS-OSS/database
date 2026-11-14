INSERT INTO HIS_CONFIG
(
    KEY,
    DEFAULT_VALUE,
    DESCRIPTION,
    CONFIG_CODE,
    MODULE_LINKS
)
SELECT
    'MOS.HIS_TREATMENT.APPOINTMENT_ZALO_SCHEDULE',
    '',
    'Cấu hình lịch gửi thông báo lịch hẹn Zalo tự động theo nhiều mốc thời gian.' || CHR(13) || CHR(10) ||
    'Định dạng: N;HH:mm, trong đó N là số ngày trước ngày hẹn, HH:mm là giờ phút gửi thông báo.' || CHR(13) || CHR(10) ||
    'Có thể cấu hình nhiều mốc, các mốc cách nhau bằng dấu |.' || CHR(13) || CHR(10) ||
    'Ví dụ: 3;10:00|1;10:00 nghĩa là gửi trước 3 ngày và trước 1 ngày, mỗi lần gửi lúc 10:00.' || CHR(13) || CHR(10) ||
    'Nếu để trống: hệ thống fallback theo hành vi cũ của NotifyAppointment.Run(), đọc cấu hình TheVietCFG.DATE_BEFORE_NOTIFY_APPOINTMENT và chạy 1 lần/ngày.',
    '01297',
    ''
FROM DUAL
WHERE NOT EXISTS
(
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'MOS.HIS_TREATMENT.APPOINTMENT_ZALO_SCHEDULE'
);
COMMIT;