WHENEVER SQLERROR EXIT FAILURE

UPDATE HIS_CONFIG SET DEFAULT_VALUE = NULL WHERE KEY = 'MOS.OLD_SYSTEM.HMS.EXAM_STYLE_MAPPING';

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.HIS_SERVICE_REQ.CHECKING_UNFINISH_SUBCINICAL_PERMISSION', '0', '1: Có kiểm tra quyền khi thực hiện hủy kết thúc dịch vụ CLS: chỉ cho phép người được thiết lập quyền trong chức năng "Nhân viên", mới được phép hủy kết thúc CLS của người khác');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('MOS.HIS_TRANSACTION.IS_AUTO_REPAY_AFTER_BILLING', '0', '1: Sau khi thực hiện thanh toán thành công, kiểm tra nếu BN thừa tiền và hồ sơ đã kết thúc điều trị thì tự động tạo giao dịch hoàn ứng với số tiền BN còn thừa');