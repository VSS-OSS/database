INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
    'MOS.SMS.ZENIFY_CONFIG',
    '',
    'Cấu hình kết nối Zenify ZNS. Chỉ đọc khi MOS.SMS.ZALO_ENABLE = 3.' || CHR(13) || CHR(10) ||
    'Các cặp TÊN=giá trị cách nhau bằng dấu |, giá trị không được chứa dấu |.' || CHR(13) || CHR(10) ||
    'Format: API_KEY=...|API_SECRET=...|OA_ID=...|BASE_URL=https://gateway.callstack.vn|PHONE_FORMAT=84|TIMEOUT=30|DLR=0' || CHR(13) || CHR(10) ||
    'Bắt buộc: API_KEY, API_SECRET, OA_ID. BASE_URL bỏ trống thì dùng https://gateway.callstack.vn.' || CHR(13) || CHR(10) ||
    'PHONE_FORMAT: 84 (mặc định), 0 hoặc +84. TIMEOUT: số giây chờ (mặc định 30). DLR: 1 = nhận báo cáo giao tin, mặc định 0.' || CHR(13) || CHR(10) ||
    'API_SECRET có thể để trống ở đây và khai ở appSettings MOS.SMS.ZENIFY_API_SECRET của MOS.API (đặt trên mọi máy chạy MOS).',
    '01448',
    ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.SMS.ZENIFY_CONFIG');