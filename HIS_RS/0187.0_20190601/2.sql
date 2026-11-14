WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.HIS_SERVICE_REQ.ALLOW_ONLY_ADMIN_UNFINISH_EXAM_WHICH_BEFORE_HOSPITALIZATION', '1', '1: Chỉ cho phép tài khoản quản trị mới được phép hủy kết thúc các y lệnh khám được chỉ định trước khi BN nhập viện. Khác 1: không chặn');