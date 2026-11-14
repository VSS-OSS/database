INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES  ('HIS.Desktop.Plugins.AssignPrescription.WarringIntructionUseDayNum','','Giới hạn thời gian y lệnh thuốc (đơn nội trú) so với ngày hiện tại - Mặc định null không giới hạn.
Ví dụ: Khi giới hạn kê là 7 ngày thì người dùng không được kê đơn có thời gian y lệnh > thời gian hiện tại + 7ngày');
update his_config set description = 'Bắt buộc nhập thông tin Người nhà với trẻ em < 6t (với mọi đối tượng):
1 - Bắt buộc
0 - Không bắt buộc'  where key = 'MOS.HIS_PATIENT.MUST_HAVE_NCS_INFO_FOR_CHILD';
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES  ('HIS_RS.DATA_STORE.AUTO_SELECT_OPTION','0','Có tự động chọn kho lưu trữ khi lưu bệnh án: Giá trị  0: Không tự động chọn
Giá trị 1: Tự động chọn theo kiểu M,N (có phẫu thuật, không có phẫu thuật dựa vào mã kho lưu trữ)');