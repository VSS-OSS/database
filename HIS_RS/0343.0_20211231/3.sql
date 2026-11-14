UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình mẫu chi tiết gửi hóa đơn điện tử:' || CHR(13) || CHR(10) ||
'1: Hồ sơ viện phí không phải diện khám sẽ hiển thị 1 dòng "Thu viện phí nhân dân". Hồi sơ viện phí diện khám sẽ hiển thị chi tiết dịch vụ. Hồ sơ bhyt hiển thị % BHYT và tổng hợp các loại dịch vụ không thanh toán bhyt.' || CHR(13) || CHR(10) ||
'2: chỉ hiển thị 1 dòng V/P.' || CHR(13) || CHR(10) ||
'3: chỉ hiển thị 1 dòng THANH TOÁN VIỆN PHÍ.' || CHR(13) || CHR(10) ||
'4: hiển thị chi tiết các dịch vụ được thanh toán.' || CHR(13) || CHR(10) ||
'5: Các dịch vụ có đối tượng thanh toán BHYT thì gộp lại 1 dòng. Các dịch vụ có đối tượng thanh toán khác BHYT thì hiển thị chi tiết từng dịch vụ.' || CHR(13) || CHR(10) ||
'6:dữ liệu dịch vụ chỉ thể hiện thành 6 dòng với tên là nhóm dịch vụ.' || CHR(13) || CHR(10) ||
'+ Khám bệnh: Khám bệnh' || CHR(13) || CHR(10) ||
'+ Cận lâm sàng: Xét nghiệm, chẩn đoán hình ảnh, thăm dò chức năng, nội soi, siêu âm, giải phẫu bệnh.' || CHR(13) || CHR(10) ||
'+ Phẫu thuật thủ thuật: Thủ thuật, phẫu thuật, phục hồi chức năng' || CHR(13) || CHR(10) ||
'+ GIường bệnh: Giường' || CHR(13) || CHR(10) ||
'+ THuốc, VTYT: thuốc, dịch truyền, VTYT, máu và chế phẩm máu.' || CHR(13) || CHR(10) ||
'+ Dịch vụ khác: Suất ăn, dịch vụ khá' || CHR(13) || CHR(10) ||
'+ Phẫu thuật thủ thuật: Thủ thuật, phẫu thuật, phục hồi chức năng' || CHR(13) || CHR(10) ||
'+ Đối với thanh toán khác sẽ hiển thị chi tiết dịch vụ' || CHR(13) || CHR(10) ||
'7: Các dịch vụ có đối tượng thanh toán BHYT thì gộp lại 1 dòng tổng tiền bệnh nhân cùng chi trả.' || CHR(13) || CHR(10) ||
'+ Các dịch vụ có đối tượng thanh toán BHYT và có tiền bệnh nhân tự trả sẽ hiển thị chi tiết theo phần tiền bệnh nhân tự trả(tiền bn cùng chi trả cộng vào dòng gộp trên)' || CHR(13) || CHR(10) ||
'+ Các dịch vụ có đối tượng thanh toán khác BHYT thì hiển thị chi tiết từng dịch vụ.' || CHR(13) || CHR(10) ||
'8: Mẫu gom nhóm chi tiết hóa đơn theo cấu hình HIS.Desktop.Plugins.Library.ElectronicBill.Template.Detail' || CHR(13) || CHR(10) ||
'9: gom nhóm dịch vụ theo đối tượng thanh toán.' || CHR(13) || CHR(10) ||
'+ Nếu có đối tượng thanh toán là BHYT thì hiển thị dòng đầu tiên là "Đồng chi trả bảo hiểm X%" với X là phần cùng chi trả BHYT.' || CHR(13) || CHR(10) ||
'+ Hiển thị tiền theo đối tượng sắp xếp theo tên đối tượng tăng dần.' || CHR(13) || CHR(10) ||
'+ Nếu có dịch vụ có đối tượng phụ thu thì tách phần tiền phụ thu và tiền bệnh nhân tự trả với đối tượng BHYT hiển thị tiền phụ thu ở cuối cùng.' || CHR(13) || CHR(10) ||
'10: - Chi tiết cố định theo viện 199'

WHERE KEY = 'HIS.Desktop.Plugins.Library.ElectronicBill.Template';

UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình các keytag trường thông tin động.' || CHR(13) || CHR(10) ||
'Các key cách nhau bởi dấu gạch đứng "|" và theo thứ tự:' || CHR(13) || CHR(10) ||
'1.Tổng chi phí' || CHR(13) || CHR(10) ||
'2.Qũy BHYT thanh toán' || CHR(13) || CHR(10) ||
'3.Số tiền BN cùng chi trả BHYT' || CHR(13) || CHR(10) ||
'4.Số tiền các quỹ tài trợ, khác' || CHR(13) || CHR(10) ||
'5.Số tiền BN thanh toán' || CHR(13) || CHR(10) ||
'Từ 6 trở đi có thể bổ sung thông tin động theo dạng <keyTag>#<keyLabel>#<Value> trong đó:' || CHR(13) || CHR(10) ||
'<keyTag> là giá trị điền vào thẻ <keyTag></keyTag> trong xml hóa đơn gốc' || CHR(13) || CHR(10) ||
'<keyLabel> là giá trị điền vào thẻ <keyLabel></keyLabel> trong xml hóa đơn gốc' || CHR(13) || CHR(10) ||
'<Value> là các key với giá trị tương ứng' || CHR(13) || CHR(10) ||
'+ YOB: Năm sinh (4 ký tự năm sinh)' || CHR(13) || CHR(10) ||
'+ AGE: Tuổi (tuổi giống key trên mẫu <#FlFuncCalculateAge(<#DOB;>;tuổi;tháng tuổi;ngày tuổi;giờ tuổi)>)' || CHR(13) || CHR(10) ||
'+ TREATMENT_CODE: Mã hồ sơ điều trị' || CHR(13) || CHR(10) ||
'+ PATIENT_CODE: Mã bệnh nhân' || CHR(13) || CHR(10) ||
'+ CURRENT_ROOM_DEPARTMENT: Khoa/phòng hiện tại của hồ sơ. cùng thông tin khoa/phòng tại chức năng ""Viện phí""' || CHR(13) || CHR(10) ||
'+ PATIENT_TYPE_NAME: Đối tượng bệnh nhân.' || CHR(13) || CHR(10) ||
'+ TREATMENT_TYPE_NAME: Diện điều trị.' || CHR(13) || CHR(10) ||
'+ IN_TIME: Thời gian vào viện' || CHR(13) || CHR(10) ||
'+ OUT_TIME: Thời gian ra viện' || CHR(13) || CHR(10) ||
'Nếu <Value> giá trị chưa được phần mềm cung cấp thì nội dung sẽ giữ nguyên phần giá trị do người dùng khai báo'

WHERE KEY = 'HIS.Desktop.Plugins.Library.ElectronicBill.Viettel.Metadata';

Commit;