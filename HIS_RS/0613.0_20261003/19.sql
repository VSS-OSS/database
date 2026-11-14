INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_SUPPORT_REQUEST.ENABLE', '0',
'Bật luồng gửi yêu cầu hỗ trợ tới bộ phận quản trị bệnh viện. Dùng chung cho giao diện và tầng nghiệp vụ phía máy chủ.' || CHR(13) || CHR(10) ||
'- 1: Bật. Người dùng được tạo yêu cầu hỗ trợ, bộ phận quản trị tiếp nhận và xử lý tại chức năng Quản lý yêu cầu hỗ trợ.' || CHR(13) || CHR(10) ||
'- Khác 1 hoặc không khai báo: Tắt (mặc định).', '01446', 'HIS.Desktop.Plugins.SupportRequestManagement'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SUPPORT_REQUEST.ENABLE');
COMMIT;
