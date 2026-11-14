WHENEVER SQLERROR EXIT FAILURE

UPDATE EMR_CONFIG SET DESCRIPTION = 'Tùy chọn khi mở 1 văn bản có HIS_CODE đã tồn tại trên EMR.' || CHR(13) || CHR(10) || 
'0 - Cảnh báo.' || CHR(13) || CHR(10) || 
'1 - Chặn (mở văn bản cũ).' || CHR(13) || CHR(10) || 
'2 - Văn bản đã ký hoặc đã thiết lập ký thì mới ko cho tạo lại. Còn Chỉ tạo văn bản mà không có thiết lập ký hay hủy thì cho tạo bình thường.' WHERE KEY = 'EMR.EMR_DOCUMENT.DULICATE_HIS_CODE.WARNING_OPTION'
;

COMMIT;