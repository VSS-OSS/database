WHENEVER SQLERROR EXIT FAILURE

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('His.Desktop.Plugins.ReqUser.IsShowingInTheSameDepartment', '0', '1: Khi chỉ định DVKT, hay kê đơn, danh sách "người chỉ định" chỉ hiển thị các tài khoản thuộc khoa mà người dùng đang làm việc', 'HIS.Desktop.Plugins.AssignPrescriptionYHCT,HIS.Desktop.Plugins.AssignPrescriptionPK,HIS.Desktop.Plugins.AssignService');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.ServiceExecute.IsHideConcludeAndNoteByDefault', '0', '1: Mặc định ẩn vùng thông tin nhập ghi chú, kết luận ở màn hình xử lý. 0: không ẩn', 'HIS.Desktop.Plugins.ServiceExecute');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.ChooseRoom.UpdateReposibilityUserOfRoom', '0', '1: Thực hiện cập nhật thông tin người chịu trách nhiệm khi người dùng (không phải là quản trị) thực hiện chọn phòng làm việc. 0: Không cập nhật', 'HIS.Desktop.Plugins.ChooseRoom');