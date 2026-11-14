UPDATE HIS_CONFIG SET DESCRIPTION = 'Mô tả: Loại giao dịch khi thanh toán QR nếu loại yêu cầu thanh toán TRANS_REQ_TYPE là 1(Yêu cầu thanh toán theo từng y lệnh(có gắn dịch vụ)) hoặc 2 (Yêu cầu thanh toán theo số tiền còn thiếu (có gắn với dịch vụ)) hoặc 3 (Yêu cầu thanh toán theo tổng số tiền còn thiếu (không gắn với dịch vụ))'|| CHR(13) || CHR(10) ||
'1: Luôn cập nhật trạng thái của y lệnh kê thuốc ngoài kho sang "Hoàn thành", “Đang xử lý”, “Chưa xử lý” ' || CHR(13) || CHR(10) ||
'Khác 1: Không cập nhật (trừ khi cấu hình "Tự động tạo phiếu xuất bán khi kê đơn ngoài kho" (MOS.HIS_SERVICE_REQ.IS_AUTO_CREATE_SALE_EXP_MEST) được bật'
WHERE  KEY = 'MOS.HIS_SERVICE_REQ.UPDATE_STATUS_ALONG_WITH_SALE_EXP_MEST';
COMMIT;