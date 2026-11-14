UPDATE HIS_CONFIG SET DESCRIPTION =  
'Cấu hình định dạng hướng dẫn sử dụng ở màn hình kê đơn'|| CHR(13) || CHR(10) ||
'- 1: Ngày <đường dùng> <số lượng tổng số 1 ngày> <đơn vị> / số lần : thời điểm trong ngày : số lượng <Dạng dùng>' || CHR(13) || CHR(10) ||
'         Ví dụ: ngày uống 4 viên/ 4 lần: sáng 1, trưa 1, chiều 1, tối 1 sau ăn' || CHR(13) || CHR(10) ||
'- 2: Ngày <đường dùng> số lần : thời điểm trong ngày : số lượng <Dạng dùng>' || CHR(13) || CHR(10) ||
'         Ví dụ: ngày uống 4 lần: sáng 1, trưa 1, chiều 1, tối 1 sau ăn' || CHR(13) || CHR(10) ||
'     (Không nhập sáng trưa chiều tối sẽ không ra hướng dẫn sử dụng)' || CHR(13) || CHR(10) ||
'- 3: ' || CHR(13) || CHR(10) ||
'     + Đối với màn hình kê đơn không phải YHCT: <Số lượng> <đơn vị>/lần * <Số lần>/ngày (<Định dạnh như cấu hình giá trị 1>)' || CHR(13) || CHR(10) ||
'     số lượng: số lượng thấp nhất trong 1 lần dùng/số ngày dùng làm tròn đến 2 chữ số sau phần thập phân' || CHR(13) || CHR(10) ||
'         Ví dụ: Thuốc A được kê là Ngày uống 3 viên chia 2 lần, sáng 1 viên, chiều 2 viên thì hiển thị: 1 viên/lần * 2 lần/ngày (Ngày uống 3 viên chia 2 lần, sáng 01 viên, chiều 02 viên)' || CHR(13) || CHR(10) ||
'     + Đối với màn hình kê đơn YHCT: <số lượng> <đơn vị> * 1 thang * <số ngày>' || CHR(13) || CHR(10) ||
'         Ví dụ: Thuốc thang A: 12g/thang, uống 5 thang: Trên xml thể hiện: 12g*1 thang*5 ngày' || CHR(13) || CHR(10) ||
'- 4: < Đường dùng> <Tổng số ngày> ngày. Ngày <đường dùng> <số lượng tổng số 1 ngày> <đơn vị> / số lần : thời điểm trong ngày : số lượng <Dạng dùng>' || CHR(13) || CHR(10) ||
'         Ví dụ : Uống 4 ngày. Ngày uống 4 lần sáng 1, trưa 1, chiều 1, tối 1 sau ăn' || CHR(13) || CHR(10) ||
'- 5: <Đường dùng>, <Cách dùng>, thời điểm trong ngày: <số lượng> <đơn vị>' || CHR(13) || CHR(10) ||
'         Ví dụ : Uống, Sau ăn, sáng 1 viên, chiều 1 viên' || CHR(13) || CHR(10) ||
'- 6: ' || CHR(13) || CHR(10) ||
'     + Đối với màn hình kê đơn không phải YHCT: <Số lượng> <đơn vị>/lần * <Số lần>/ngày * <số ngày sử dụng> [<tổng số thuốc>/ngày]' || CHR(13) || CHR(10) ||
'         Ví dụ: Liều dùng của thuốc A: 2 viên/lần, 2 lần/ngày, sử dụng trong 5 ngày thì được ghi như sau: 2 viên/lần * 2 lần/ngày * 5 ngày [4 viên/ngày].' || CHR(13) || CHR(10) ||
'                Liều dùng của thuốc A, sáng: 3 viên, chiều: 2 viên, tối: 1 viên. Như vậy, sẽ ghi như sau: Sáng: 3 viên, Chiều: 2 viên, Tối: 1 viên [6 viên/ngày].' || CHR(13) || CHR(10) ||
'     + Đối với màn hình kê đơn YHCT: <số lượng><đơn vị> * <số thang> * <số ngày>' || CHR(13) || CHR(10) ||
'         Ví dụ: Bài Lục vị có vị thuốc Thục địa 12g/1 thang, được kê cho người bệnh uống 05 ngày, thì Liều dùng là: 12g * 1 thang * 5 ngày.'
WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescription.TutorialFormat';

COMMIT;