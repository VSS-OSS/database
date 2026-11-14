INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION, module_links) 
VALUES ('MOS.HIS_SERVICE_REQ.UPDATE_STATUS_ALONG_WITH_SALE_EXP_MEST','1','Cấu hình tùy chọn cập nhật trạng thái của y lệnh kê thuốc ngoài kho khi thực xuất phiếu xuất bán' || CHR(13) || CHR(10) ||
'- 1: Luôn cập nhật trạng thái của y lệnh kê thuốc ngoài kho sang "Hoàn thành" nếu phiếu xuất bán tương ứng được thực xuất' || CHR(13) || CHR(10) ||
'- Khác 1: Không cập nhật (trừ khi cấu hình "Tự động tạo phiếu xuất bán khi kê đơn ngoài kho" (MOS.HIS_SERVICE_REQ.IS_AUTO_CREATE_SALE_EXP_MEST) được bật ',',HIS.Desktop.Plugins.AssignPrescriptionCLS,HIS.Desktop.Plugins.AssignPrescriptionPK,');

commit;
