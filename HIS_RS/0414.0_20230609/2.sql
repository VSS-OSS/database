BEGIN
DBMS_SCHEDULER.SET_ATTRIBUTE( NAME => '"HIS_RS"."J_AUTO_RESET_REGISTER_GATE"', ATTRIBUTE => 'comments', VALUE => 'Reset số thứ tự được cấp của dãy về 0 khi sang ngày mới');
DBMS_SCHEDULER.SET_ATTRIBUTE( NAME => '"HIS_RS"."J_AUTO_SET_IS_NOT_TAKEN"', ATTRIBUTE => 'comments', VALUE => 'Đánh dấu đơn phòng khám và đơn xuất bán thành không lấy và trả khả dụng nếu chưa thực xuất');
DBMS_SCHEDULER.SET_ATTRIBUTE( NAME => '"HIS_RS"."J_AUTO_SET_IS_WAIT_CHILD"', ATTRIBUTE => 'comments', VALUE => 'Cập nhật trạng thái hoàn thành y lệnh cận lâm sàng trên y lệnh khám.');
DBMS_SCHEDULER.SET_ATTRIBUTE( NAME => '"HIS_RS"."J_AUTO_UPDATE_AMOUNT_TEMP"', ATTRIBUTE => 'comments', VALUE => 'Cập nhật số lượng giường tạm tính lên 1 khi sang ngày mới.');
DBMS_SCHEDULER.SET_ATTRIBUTE( NAME => '"HIS_RS"."J_AUTO_UPDATE_BED_AMOUNT_TEMP"', ATTRIBUTE => 'comments', VALUE => 'Tạo mới giường tạm tính khi sang ngày mới');
DBMS_SCHEDULER.SET_ATTRIBUTE( NAME => '"HIS_RS"."J_AUTO_UPDATE_RESPONSIBLE_ROOM"', ATTRIBUTE => 'comments', VALUE => 'Cập nhật thông tin bác sĩ đang làm việc(đăng nhập) vào thông tin bác sĩ phụ trách phòng');
DBMS_SCHEDULER.SET_ATTRIBUTE( NAME => '"HIS_RS"."J_CHECK_STOCK_INVENTORY"', ATTRIBUTE => 'comments', VALUE => 'Kiểm tra số lượng nhập xuất của thuốc, vật tư trong hệ thống. Nếu có sai khác thông tin tồn và khả dụng thì cập nhật lại dữ liệu');
DBMS_SCHEDULER.SET_ATTRIBUTE( NAME => '"HIS_RS"."J_DELETE_BEAN"', ATTRIBUTE => 'comments', VALUE => 'Xóa dữ liệu thuốc, vật tư đã xuất ra khỏi kho');
DBMS_SCHEDULER.SET_ATTRIBUTE( NAME => '"HIS_RS"."J_DELETE_EXPIRED_CONTACT"', ATTRIBUTE => 'comments', VALUE => 'Xóa dữ liệu tiếp xúc với F0 nếu thời gian quá 30 ngày.');
DBMS_SCHEDULER.SET_ATTRIBUTE( NAME => '"HIS_RS"."J_DELETE_SERE_SERV"', ATTRIBUTE => 'comments', VALUE => 'Xóa hoàn toàn dữ liệu dịch vụ có trạng thái xóa ra khỏi cơ sở dữ liệu.');
DBMS_SCHEDULER.SET_ATTRIBUTE( NAME => '"HIS_RS"."J_RESET_CODE_BY_YEAR"', ATTRIBUTE => 'comments', VALUE => 'Thiết lập lại thông tin mã phiếu xuất, phiếu nhập, hồ sơ điều trị, bệnh nhân theo từng năm');
DBMS_SCHEDULER.SET_ATTRIBUTE( NAME => '"HIS_RS"."J_SET_NOT_TAKEN_BY_NO_EXECUTE"', ATTRIBUTE => 'comments', VALUE => 'Đánh dấu đơn phòng khám và đơn xuất bán thành không lấy và trả khả dụng nếu được đánh dấu là không thực hiện');
DBMS_SCHEDULER.SET_ATTRIBUTE( NAME => '"HIS_RS"."J_SET_REQ_IS_NOT_IN_DEBT"', ATTRIBUTE => 'comments', VALUE => 'Cập nhật trạng thái không nợ viện phí cho y lệnh');
DBMS_SCHEDULER.SET_ATTRIBUTE( NAME => '"HIS_RS"."J_UNLOCK_EXPIRED_BEAN"', ATTRIBUTE => 'comments', VALUE => 'Giải phóng các thuốc, vật tư bị chiếm khả dụng khi bác sĩ đang kê nhưng không thực hiện tạo đơn.');
DBMS_SCHEDULER.SET_ATTRIBUTE( NAME => '"HIS_RS"."J_UPDATE_AMOUNT_TEMP_BORROW"', ATTRIBUTE => 'comments', VALUE => 'Cập nhật tăng số ngày mượn thẻ');
DBMS_SCHEDULER.SET_ATTRIBUTE( NAME => '"HIS_RS"."J_UPDATE_AVERAGE_ETA"', ATTRIBUTE => 'comments', VALUE => 'Cập nhật thời gian trung bình xử lý 1 dịch vụ của 1 phòng xử lý.');
END;