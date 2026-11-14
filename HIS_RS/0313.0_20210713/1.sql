UPDATE HIS_CONFIG SET
DESCRIPTION = 'Cấu hình định dạng hướng dẫn sử dụng ở màn hình kê đơn'  || CHR(13) || CHR(10) ||
'- 1: Ngày <đường dùng> <số lượng tổng số 1 ngày> <đơn vị> / số lần : thời điểm trong ngày : số lượng <Dạng dùng>' || CHR(13) || CHR(10) ||
'Ví dụ: ngày uống 4 viên/ 4 lần: sáng 1, trưa 1, chiều 1, tối 1 sau ăn' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 2: Ngày <đường dùng> số lần : thời điểm trong ngày : số lượng <Dạng dùng>' || CHR(13) || CHR(10) ||
'Ví dụ: ngày uống 4 lần: sáng 1, trưa 1, chiều 1, tối 1 sau ăn' || CHR(13) || CHR(10) ||
'(Không nhập sáng trưa chiều tối sẽ không ra hướng dẫn sử dụng)' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 3:' || CHR(13) || CHR(10) ||
'+ Đối với màn hình kê đơn không phải YHCT: <Số lượng> <đơn vị>/lần * <Số lần>/ngày' || CHR(13) || CHR(10) ||
'Ví dụ: Thuốc A được kê là Ngày uống 2 viên chia 2 lần, sáng 1 viên, chiều 1 viên thì trên xml thể hiện: 1 viên/lần * 2 lần/ngày' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'+ Đối với màn hình kê đơn YHCT: <số lượng> <đơn vị> * 1 thang * <số ngày>' || CHR(13) || CHR(10) ||
'Ví dụ: Thuốc thang A: 12g/thang, uống 5 thang: Trên xml thể hiện: 12g*1 thang*5 ngày' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 4: < Đường dùng> <Tổng số ngày> ngày. Ngày <đường dùng> <số lượng tổng số 1 ngày> <đơn vị> / số lần : thời điểm trong ngày : số lượng <Dạng dùng>' || CHR(13) || CHR(10) ||
'ví dụ : Uống 4 ngày. Ngày uống 4 lần sáng 1, trưa 1, chiều 1, tối 1 sau ăn'
WHERE

KEY='HIS.Desktop.Plugins.AssignPrescription.TutorialFormat';

commit;