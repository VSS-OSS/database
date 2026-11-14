UPDATE HIS_CONFIG SET DESCRIPTION =
       'Lọc ô "Tờ điều trị" ở các màn kê đơn/chỉ định (Kê đơn, Kê đơn YHCT, Kê đơn CLS, Kê đơn chạy thận, Chỉ định dịch vụ, Chỉ định giải phẫu bệnh) theo người tạo tờ điều trị.' || CHR(13) || CHR(10) ||
       '- 1: Chỉ hiện tờ điều trị do người chỉ định tạo, tự chọn sẵn tờ mới nhất của người chỉ định trong ngày y lệnh. Đổi người chỉ định thì danh sách lọc và chọn lại theo người mới. Sửa đơn vẫn giữ tờ đang gắn.' || CHR(13) || CHR(10) ||
       '- Khác 1 hoặc để trống: Hiện tất cả tờ điều trị (như cũ).'
     , MODULE_LINKS = 'HIS.Desktop.Plugins.AssignPrescriptionPK,HIS.Desktop.Plugins.AssignPrescriptionYHCT,HIS.Desktop.Plugins.AssignPrescriptionCLS,HIS.Desktop.Plugins.AssignPrescriptionKidney,HIS.Desktop.Plugins.AssignService,HIS.Desktop.Plugins.AssignPaan'
 WHERE KEY = 'HIS.Desktop.Plugins.Tracking.AssignToOwnTrackingOption';
COMMIT;
