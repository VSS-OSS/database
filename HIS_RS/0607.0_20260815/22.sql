INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_NUM_ORDER_BLOCK.HOLD_MINUTE', '',
'Thời gian giữ chỗ khung giờ khám khi người dùng đang chọn (đơn vị: phút):' || CHR(13) || CHR(10) ||
'Để trống hoặc <= 0: không giữ chỗ, chạy như hiện tại' || CHR(13) || CHR(10) ||
'> 0: giữ khung giờ trong số phút này kể từ lúc chọn; quá hạn mà chưa lưu lịch khám thì tự nhả cho người khác đặt' || CHR(13) || CHR(10) ||
'Áp dụng cho tất cả các kênh đặt lịch: HIS, Web, App, Zalo', '01380',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_NUM_ORDER_BLOCK.HOLD_MINUTE');
COMMIT;
