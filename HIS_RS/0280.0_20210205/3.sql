INSERT INTO HIS_CONFIG (KEY, DESCRIPTION, DEFAULT_VALUE, MODULE_LINKS) VALUES ('MOS.PACS.FHIR_CONNECT_INFO', 'Cấu hinh thông tin kết nối hệ thống PACS bằng bản tin FHIR'|| CHR(13) || CHR(10) || 
'Cấu hình có dạng: <địa chỉ server FHIR>|<tên đăng nhập>|<mật khẩu>'|| CHR(13) || CHR(10) ||
'Ví dụ: http://113.161.118.30:8080/iFHIR1/baseR4|client-test|client@fhir123','', '');


UPDATE HIS_CONFIG SET
DESCRIPTION = 'Cấu hình kết nối hệ thống Pacs:'|| CHR(13) || CHR(10) || 
'0: Không kết nối đến hệ thống Pacs'|| CHR(13) || CHR(10) || 
'1: Kết nối đến hệ thống Pacs của Vietsens'|| CHR(13) || CHR(10) || 
'2: Kết nối đến hệ thống Pacs của Sancy'|| CHR(13) || CHR(10) || 
'3: Kết nối đến hệ thống Pacs của BachKhoa đồng bộ dữ liệu bằng FHIR'
WHERE KEY = 'MOS.PACS.INTEGRATE_OPTION';

INSERT INTO HIS_CONFIG (KEY, DESCRIPTION, DEFAULT_VALUE, MODULE_LINKS) VALUES ('MOS.PACS.PATIENT_CODE_PREFIX', 'Cấu hình điền gia trị tiền tố của mã bệnh nhân khi đưa vào dữ liệu HL7 gửi yêu cầu sang PACS','', '');

INSERT INTO HIS_CONFIG (KEY, DESCRIPTION, DEFAULT_VALUE, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.Library.ElectronicBill.Template.Detail', 'Khai báo thông tin gom nhóm chi tiết hóa đơn điện tử. Giá trị khai báo tại key có dạng'|| CHR(13) || CHR(10) || 
'[{"Display":"","ServiceCodes":"","ServiceTypeCodes":"","IsSplit":0,"NumOrder":0},{"Display":"","ServiceCodes":"","ServiceTypeCodes":"","IsSplit":0,"NumOrder":0},...]' || CHR(13) || CHR(10) || 
'Với thông tin' || CHR(13) || CHR(10) || 
'Display : nội dung hiển thị lên trên hóa đơn điện tử' || CHR(13) || CHR(10) || 
'ServiceCodes: Danh sách các mã dịch vụ sẽ được gom vào nhóm phân cách với nhau bởi dấu |' || CHR(13) || CHR(10) || 
'ServiceTypeCodes: Danh sách các loại dịch vụ sẽ được gom vào nhóm phân cách với nhau bởi dấu |' || CHR(13) || CHR(10) || 
'IsSplit: 1-hiển thị chi tiết các dịch vụ thuộc ServiceCodes hoặc ServiceTypeCodes được thiết lập. 0- gom tất cả lại và hiển thị tên theo Display' || CHR(13) || CHR(10) || 
'NumOrder: Thứ tự hiển thị' || CHR(13) || CHR(10) || 
'Sau khi gom nhóm các dịch vụ theo cấu hình nếu vẫn còn dịch vụ thì sẽ hiển thị chi tiết các dịch vụ.'
,'', 'HIS.Desktop.Plugins.TransactionBill');

UPDATE HIS_CONFIG SET
DESCRIPTION = 'Cấu hình mẫu chi tiết gửi hóa đơn điện tử:' || CHR(13) || CHR(10) ||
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
'Mặc định là 1.'
WHERE
KEY ='HIS.Desktop.Plugins.Library.ElectronicBill.Template';

Commit;