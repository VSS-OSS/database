UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình tùy chọn cập nhật trạng thái của y lệnh kê thuốc ngoài kho khi thực xuất phiếu xuất bán' || CHR(13) || CHR(10) ||
'- 1: Luôn cập nhật trạng thái của y lệnh kê thuốc ngoài kho sang "Hoàn thành", “Đang xử lý”, “Chưa xử lý”' || CHR(13) || CHR(10) ||
'- Khác 1: Không cập nhật (trừ khi cấu hình "Tự động tạo phiếu xuất bán khi kê đơn ngoài kho" (MOS.HIS_SERVICE_REQ.IS_AUTO_CREATE_SALE_EXP_MEST) được bật'
where key = 'MOS.HIS_SERVICE_REQ.UPDATE_STATUS_ALONG_WITH_SALE_EXP_MEST';
COMMIT;