UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình cảnh báo trần chi phí BHYT.'|| CHR(13) || CHR(10) ||
'Đăt 1: Có cảnh báo trần chi phí BHYT(khi mở màn hình chỉ định DVKT, và kê đơn, thực hiện lấy các dữ liệu cấu hình trần BHYT để kiểm tra (HIS_WARNING_FEE_CFG)- Nếu tổng chi phí BHYT của hồ sơ vượt quá định mức thì hiển thị cảnh báo. Nhưng vẫn cho phép người dùng lưu.).'
|| CHR(13) || CHR(10) || 'Đăt 2: Có cảnh báo trần chi phí BHYT(khi mở màn hình chỉ định DVKT, kê đơn, thực hiện lấy các dữ liệu cấu hình trần BHYT để kiểm tra (HIS_WARNING_FEE_CFG)- Nếu tổng chi phí BHYT của hồ sơ vượt quá định mức thì hiển thị cảnh báo "Số tiền đã kê X cho BHYT đã vượt mức giới hạn Y là Z". Khi lưu (kê đơn) cũng cảnh báo nhưng vẫn cho phép người dùng lưu.).' 
|| CHR(13) || CHR(10) ||'Đặt giá trị khác: Không cảnh báo.'
WHERE KEY = 'His.Desktop.IsUsingWarningHeinFee';

commit;