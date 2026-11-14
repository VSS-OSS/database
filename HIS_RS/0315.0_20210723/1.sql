UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình lựa chọn màn hình thanh toán' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Thanh toán 1 sổ' || CHR(13) || CHR(10) ||
'- 2: Thanh toán 2 sổ' 
WHERE KEY = 'HIS.Desktop.TransactionBillSelect';

UPDATE HIS_CONFIG SET DESCRIPTION = 'Tùy chọn tự động tích vào checkbox "Kết chuyển" lúc thanh toán hay không' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Không tự động tích' || CHR(13) || CHR(10) ||
'- 2: Luôn tự động tích' || CHR(13) || CHR(10) ||
'- 3: Chỉ tự động tích khi hồ sơ đã kết thúc điều trị. ' || CHR(13) || CHR(10) ||
'- 4: Checkbox "Kết chuyển" sẽ bị disable, không cho phép người dùng sửa. Phần mềm sẽ tự động tích nếu người dùng sử dụng chức năng "Thanh toán", bỏ tích nếu người dùng sử dụng chức năng "Thu trực tiếp"' 
WHERE KEY = 'HIS.TRANSACTION.BILL.AUTO_CARRY_FORWARD';


UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình có làm tròn tiền trên hóa đơn điện tử hay không' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Làm tròn phần chi tiết và tổng tiền trên hóa đơn.' || CHR(13) || CHR(10) ||
'- Khác 1: Không làm tròn.' 
WHERE KEY = 'HIS.Desktop.Plugins.Library.ElectronicBill.RoundTransactionAmount';


UPDATE HIS_CONFIG SET DESCRIPTION = 'Cấu hình có tự động hoàn ứng sau khi thực hiện thanh toán hay không' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Sau khi thực hiện thanh toán thành công, kiểm tra nếu hồ sơ thừa tiền và đã kết thúc điều trị thì tự động tạo giao dịch hoàn ứng với số tiền còn thừa' || CHR(13) || CHR(10) ||
'- Khác 1: Không tự động' 
WHERE KEY = 'MOS.HIS_TRANSACTION.IS_AUTO_REPAY_AFTER_BILLING';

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
'+ Nếu có dịch vụ có đối tượng phụ thu thì tách phần tiền phụ thu và tiền bệnh nhân tự trả với đối tượng BHYT hiển thị tiền phụ thu ở cuối cùng.'

WHERE KEY = 'HIS.Desktop.Plugins.Library.ElectronicBill.Template';


COMMIT;