INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_REGISTER_REQ.IS_ISSUE_WITH_IDENTITY', '',
'Bật (1) / tắt (0) tính năng "Lấy số thứ tự có xác định người bệnh". Dùng chung cho màn Ki-ốt (hiện popup), máy chủ (lưu định danh, kiểm tra giới hạn) và Tiếp đón 2 (nạp sẵn khi gọi số).' || CHR(13) || CHR(10) ||
'Không có bản ghi hoặc rỗng = tắt','01423', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_REGISTER_REQ.IS_ISSUE_WITH_IDENTITY');
COMMIT;  