UPDATE HIS_CONFIG SET 
DESCRIPTION = 'Cấu hình tùy chọn sửa yêu cầu khám' || CHR(13) || CHR(10)  || CHR(13) || CHR(10) ||
'- 0: Luôn tạo ra yêu cầu khám mới (có mã mới)và cập nhật lại yêu cầu cũ thành "không thực hiện". Chỉ cho phép thực hiện khi yêu cầu khám chưa được thanh toán/tạm ứng' || CHR(13) || CHR(10)  || CHR(13) || CHR(10) ||
'- 1: Không tạo ra yêu cầu mới nếu đối tượng thanh toán không phải là BHYT và công khám mới có cùng giá với công khám cũ (vẫn cho thực hiện trong trường hợp đã thanh toán/tạm ứng). Nếu đối tượng thanh toán là BHYT hoặc công khám mới có giá khác với công khám cũ thì sẽ xử lý tương tự tùy chọn 0 (tạo yêu cầu mới và chỉ cho phép thực hiện nếu chưa thanh toán/tạm ứng)' || CHR(13) || CHR(10)  || CHR(13) || CHR(10) ||
'- 2: Không tạo ra yêu cầu mới. Chỉ cho phép thực hiện nếu chưa được thanh toán/tạm ứng'
 WHERE KEY = 'MOS.HIS_SERVICE_REQ.CHANGING_EXAM_OPTION';
 
 COMMIT;