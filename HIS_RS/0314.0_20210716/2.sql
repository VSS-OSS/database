INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.TrackingPrint.UsedDayCountingOption', '4', 'Tùy chọn hiển thị "Số ngày sử dụng thuốc" trên tờ điều trị (chỉ áp dụng đối với biểu mẫu .repx). Cụ thể:' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Hiển thị số ngày sử dụng thuốc theo nhóm thuốc' || CHR(13) || CHR(10) ||
'- 2: Theo loại thuốc' || CHR(13) || CHR(10) ||
'- 3: Theo hoạt chất và đường dùng (2 thuốc khác nhau nhưng có hoạt chất và đường dùng giống nhau thì vẫn được đánh số ngày sử dụng thuốc)' || CHR(13) || CHR(10) ||
'- 4: Nếu loại thuốc được check "Đếm số ngày dùng" thì hiển thị đếm số ngày sử dụng theo loại thuốc, nếu không sẽ hiển thị theo nhóm thuốc.', 'HIS.Desktop.Plugins.HisTrackingList, HIS.Desktop.Plugins.TrackingCreate');

DELETE HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.TrackingPrint.ShowKeySTT';

UPDATE HIS_CONFIG SET VALUE = 3 WHERE KEY = 'HIS.Desktop.Plugins.TrackingPrint.UsedDayCountingOption' AND EXISTS (SELECT 1 FROM HIS_BRANCH WHERE HEIN_MEDI_ORG_CODE = '40001');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('EXE.WAITING_SCREEN.FONT_SIZE__DANH_SACH_CHO', '25', 'Cỡ chữ "Danh sách chờ khám" và "Danh sách chờ đọc kết quả" của danh sách bệnh nhân ở màn hình chờ 5', 'HIS.Desktop.Plugins.CallPatientVer5');

UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình tùy chọn kiểm tra theo "Phác đồ"'|| CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Có kiểm tra dịch vụ được chỉ định có nằm trong danh sách đã được cấu hình tương ứng với ICD của bệnh nhân hay không. Nếu tồn tại dịch vụ không được cấu hình thì hiển thị thông báo và không cho lưu.'|| CHR(13) || CHR(10) ||
'- 2: Có kiểm tra, nhưng chỉ hiển thị cảnh báo'|| CHR(13) || CHR(10) ||
'- 3: Kiểm và hiển thị các chẩn đoán phù hợp để người dùng chọn bổ sung vào thông tin chẩn đoán của y lệnh'|| CHR(13) || CHR(10) ||
'- Giá trị khác: Không kiểm tra'
WHERE KEY = 'HIS.HIS_ICD_SERVICE.HAS_CHECK';

UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình có bắt buộc kiểm tra theo "Phác đồ" hay không.'|| CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Kiểm tra với mọi trường hợp: cả có phác đồ và không có phác đồ.'|| CHR(13) || CHR(10) ||
'- Giá trị khác: Chỉ kiểm tra với trường hợp có phác đồ'
WHERE KEY = 'HIS.HIS_ICD_SERVICE.HAS_REQUIRE_CHECK';


UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình cho phép người dùng thực hiện cập nhật dữ liệu "Phác đồ" khi chỉ định/kê đơn hay không'|| CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Cho phép người dùng cập nhật' || CHR(13) || CHR(10) ||
'- 0: Không cho phép'
WHERE KEY = 'HIS.HIS_ICD_SERVICE.ALLOW_UPDATE';

UPDATE HIS_CONFIG SET 
DESCRIPTION = 'Có bổ sung thông tin thuế khi tạo hóa đơn điện tử viettel hay không' || CHR(13) || CHR(10) ||
'1 - Bổ sung thông tin thuế theo thông tin chi tiết thanh toán' || CHR(13) || CHR(10) ||
'khác - Thông tin thuế để giá trị rỗng ("TaxBreakdown":[])'
WHERE KEY = 'HIS.Desktop.Plugins.Library.ElectronicBill.Viettel.TaxBreakdown';

UPDATE HIS_CONFIG SET
DESCRIPTION = 'Cấu hình định dạng hướng dẫn sử dụng ở màn hình kê đơn'  || CHR(13) || CHR(10) ||
'- 1: Ngày <đường dùng> <số lượng tổng số 1 ngày> <đơn vị> / số lần : thời điểm trong ngày : số lượng <Dạng dùng>' || CHR(13) || CHR(10) ||
'Ví dụ: ngày uống 4 viên/ 4 lần: sáng 1, trưa 1, chiều 1, tối 1 sau ăn' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 2: Ngày <đường dùng> số lần : thời điểm trong ngày : số lượng <Dạng dùng>' || CHR(13) || CHR(10) ||
'Ví dụ: ngày uống 4 lần: sáng 1, trưa 1, chiều 1, tối 1 sau ăn' || CHR(13) || CHR(10) ||
'(Không nhập sáng trưa chiều tối sẽ không ra hướng dẫn sử dụng)' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 3:' || CHR(13) || CHR(10) ||
'+ Đối với màn hình kê đơn không phải YHCT: <Số lượng> <đơn vị>/lần * <Số lần>/ngày (<Định dạnh như cấu hình giá trị 1>)' || CHR(13) || CHR(10) ||
'số lượng: số lượng thấp nhất trong 1 lần dùng/số ngày dùng làm tròn đến 2 chữ số sau phần thập phân' || CHR(13) || CHR(10) ||
'Ví dụ: Thuốc A được kê là Ngày uống 3 viên chia 2 lần, sáng 1 viên, chiều 2 viên thì hiển thị: 1 viên/lần * 2 lần/ngày (Ngày uống 3 viên chia 2 lần, sáng 01 viên, chiều 02 viên)' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'+ Đối với màn hình kê đơn YHCT: <số lượng> <đơn vị> * 1 thang * <số ngày>' || CHR(13) || CHR(10) ||
'Ví dụ: Thuốc thang A: 12g/thang, uống 5 thang: Trên xml thể hiện: 12g*1 thang*5 ngày' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 4: < Đường dùng> <Tổng số ngày> ngày. Ngày <đường dùng> <số lượng tổng số 1 ngày> <đơn vị> / số lần : thời điểm trong ngày : số lượng <Dạng dùng>' || CHR(13) || CHR(10) ||
'ví dụ : Uống 4 ngày. Ngày uống 4 lần sáng 1, trưa 1, chiều 1, tối 1 sau ăn'
WHERE

KEY='HIS.Desktop.Plugins.AssignPrescription.TutorialFormat';

commit;