INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'MOS.LIS.LABCONN.IS_REJECT_INVALID_MACHINE',
       '0',
       '0',
       'TK-271: Kiểm tra mã máy khi LABCONN trả kết quả xét nghiệm về HISPRO (api/HisServiceReq/UpdateResult, UpdateResultAnonymous).' || CHR(13) || CHR(10) ||
       '- 1: Từ chối cả lần gửi nếu có chỉ số mà mã máy rỗng hoặc không có trong danh mục máy (MachineId theo ID máy, MayXetNghiemID theo mã máy). API trả thất bại kèm thông báo "Mã máy [...] không tồn tại trong danh mục máy HISPRO", không lưu kết quả, ghi log để tra soát. LABCONN sửa mã máy rồi gửi lại.' || CHR(13) || CHR(10) ||
       '- 0 hoặc để trống: Như hiện tại - mã máy sai vẫn lưu kết quả (không có máy), chỉ ghi log cảnh báo.',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       NULL,
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.LIS.LABCONN.IS_REJECT_INVALID_MACHINE');
COMMIT;