UPDATE HIS_CONFIG SET
DESCRIPTION  = 'Tùy chọn áp dụng cấu hình xử lý tự động tích "không lấy" theo khoảng thời gian cấu hình trong cấu hình hệ thống HIS.EXP_MEST.AUTO_SET_IS_NOT_TAKEN.PRERIOD_BY_DAY.'|| CHR(13) || CHR(10) ||
'- 1: Áp dụng với các đơn chưa phát sinh biên lai (thanh toán, tạm ứng dịch vụ)' || CHR(13) || CHR(10) ||
'- 2: Áp dụng với các đơn chưa phát sinh biên lai (thanh toán, tạm ứng dịch vụ) và chưa khóa viện phí.' || CHR(13) || CHR(10) ||
'- Khác 1: Áp dụng với tất cả các đơn.'
WHERE KEY = 'HIS.EXP_MEST.AUTO_SET_IS_NOT_TAKEN.PRERIOD_BY_DAY.BILL_OPTION';
COMMIT;