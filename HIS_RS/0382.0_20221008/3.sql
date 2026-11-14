INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) 
VALUES ('HIS.Desktop.Plugins.AssignPrescriptionPK.ShowPresAmount','',
'Cấu hình có hiển thị cột “Số lượng kê” ở màn hình “kê đơn”, “danh sách y lệnh", “chi tiết xuất" khi số lượng được làm tròn không'|| CHR(13) || CHR(10) ||
'- 1: Có hiển thị' || CHR(13) || CHR(10) ||
'- Khác 1: Không tự động',
'HIS.Desktop.Plugins.AssignPrescriptionPK');