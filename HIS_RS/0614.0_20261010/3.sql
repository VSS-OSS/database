UPDATE HIS_CONFIG
SET DESCRIPTION =
    'Cấu hình bật/tắt tính năng gửi Zalo hoặc chọn gateway gửi tin.' || CHR(13) || CHR(10) ||
    '0 hoặc null: Tắt tính năng gửi Zalo nhắc tái khám.' || CHR(13) || CHR(10) ||
    '1: Bật gateway OneSMS (CONEK) — đọc credential từ CONEK_USERNAME, CONEK_PASSWORD, ZALO_API_BASE_URL.' || CHR(13) || CHR(10) ||
    '2: Bật gateway FNS ZNS (FPT) — đọc credential từ FNS_CONFIG.' || CHR(13) || CHR(10) ||
    '3: Bật gateway Zenify ZNS — đọc credential từ ZENIFY_CONFIG, danh sách mẫu từ ZENIFY_TEMPLATES.' || CHR(13) || CHR(10) ||
    'Giá trị khác: coi như tắt.' || CHR(13) || CHR(10) ||
    'Mặc định = 0 (tắt). Với môi trường multi-site, viện chưa cấu hình sẽ tự động không gửi tin.'
WHERE KEY = 'MOS.SMS.ZALO_ENABLE';