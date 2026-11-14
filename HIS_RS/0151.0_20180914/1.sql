INSERT INTO HIS_EXP_MEST_TYPE (ID,EXP_MEST_TYPE_CODE,EXP_MEST_TYPE_NAME) values (15,'15','Đơn phòng khám tổng hợp');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION)
VALUES ('MOS.HIS_TREATMENT.AUTO_LOCK_AFTER_REPAY', '0', '1: Tự động duyệt khóa viện phí sau khi hoàn ứng nếu hồ sơ đã kết thúc điều trị, chưa được duyệt khóa viện phí và số tiền còn phải trả của BN bằng 0. Khác 1: không tự động');