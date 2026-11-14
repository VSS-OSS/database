WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.HIS_TREATMENT.AUTO_LOCK_AFTER_FINISH_IF_HAS_NO_DEBT', '0', '1: Tự động khóa viện phí sau khi kết thúc điều trị nếu hồ sơ không còn nợ tiền. Khác 1: không tự động');