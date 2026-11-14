WHENEVER SQLERROR EXIT FAILURE

UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình số ngày tối đa mà nếu khoa có đơn điều trị quá số ngày này vẫn chưa được thực xuất sẽ không cho phép tạo đơn điều trị mới.' WHERE KEY = 'MOS.HIS_SERVICE_REQ.MAX_SUSPENDING_DAY_ALLOWED_FOR_IN_PATIENT_PRESCRIPTION';