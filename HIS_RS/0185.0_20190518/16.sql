WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION) 
SELECT 'MOS.HIS_TREATMENT.MUST_FINISH_ALL_EXAM_BEFORE_FINISH_TREATMENT', '1', '1: Bắt buộc kết thúc tất cả các yêu cầu khám trước khi kết thúc điều trị. Khác 1: không bắt buộc'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TREATMENT.MUST_FINISH_ALL_EXAM_BEFORE_FINISH_TREATMENT');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION)
VALUES ('MOS.HIS_SERVICE_REQ.ALLOW_UPDATE_SURG_INFO_AFTER_LOCKING_TREATMENT', '0', '1: Cho phép sửa thông tin xử lý PTTT khi hồ sơ đã khóa. Khác 1: Không cho phép');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION)
VALUES ('MOS.HIS_TREATMENT.ALLOW_FEE_LOCK_TIME_GREATER_THAN_SYSTEM_TIME', '0', '1: Cho phép thời gian duyệt khóa viện phí lớn hơn thời gian hiện tại của hệ thống. Khác 1: Không cho phép');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION)
VALUES ('MOS.HIS_TREATMENT.IS_USING_OUT_TIME_FOR_FEE_LOCK_TIME_IN_CASE_OF_AUTO', '0', '1: Lấy thời gian duyệt khóa viện phí theo thời gian ra viện trong trường hợp cấu hình tự động duyệt khóa viện phí. Khác 1: Không lấy');