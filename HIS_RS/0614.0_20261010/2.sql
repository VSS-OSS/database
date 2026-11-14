INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
    'MOS.SMS.ZENIFY_TEMPLATES',
    '',
    'Danh sách mẫu tin Zenify hiển thị ở popup chọn mẫu (Zenify không có API liệt kê mẫu). Chỉ đọc khi MOS.SMS.ZALO_ENABLE = 3.' || CHR(13) || CHR(10) ||
    'Định dạng mảng JSON; id bắt buộc, name/content/quality không bắt buộc:' || CHR(13) || CHR(10) ||
    '[{"id":"412345","name":"Nhắc tái khám","content":"Nội dung xem trước","quality":"HIGH"}]' || CHR(13) || CHR(10) ||
    'Các mã trong MOS.SMS.ZALO_TEMPLATE_IDS chưa có ở đây được tự thêm vào danh sách dạng LOGICAL (#mã).',
    '01449',
    ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.SMS.ZENIFY_TEMPLATES');
