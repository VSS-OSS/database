UPDATE HIS_CONFIG
SET DESCRIPTION = 'Thiết lập tùy chọn tạo yêu cầu thanh toán (sử dụng để sinh mã QR phục vụ trong các quy trình thanh toán dùng mã QR có tích hợp ngân hàng): ' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Tự động tạo yêu cầu thanh toán khi thêm/sửa/xóa chỉ định dịch vụ khám, cận lâm sàng (với đối tượng thanh toán khác BHYT và diện điều trị là Khám), tạo yêu cầu tạm ứng (với bệnh nhân điều trị nội trú) và kết thúc điều trị nếu bệnh nhân còn nợ viện phí' || CHR(13) || CHR(10) ||
'- Khác 1: Không tự động tạo yêu cầu thanh toán'
WHERE KEY = 'MOS.HIS_TRAN_REQ.AUTO_CREATE.OPTION';

COMMIT;