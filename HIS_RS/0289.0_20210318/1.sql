INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.EXPORT_XML.IS_AUTO_EXPORT_XML_CHECK_IN', null, 'Cấu hình có tự động xuất xml check in hay không.'|| CHR(13) || CHR(10) ||
'- 1: Tự động.'|| CHR(13) || CHR(10) ||
'- Khác 1: Không tự động', ',HIS.Desktop.Plugins.Register,HIS.Desktop.Plugins.RegisterV2');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.EXPORT_XML.XML_CHECK_IN_FOLDER_PATH', 'XML_CHECK_IN', 'Thư mục lưu file XML CHECK IN trên server trong trường hợp cấu hình tự động xuất XML', ',HIS.Desktop.Plugins.Register,HIS.Desktop.Plugins.RegisterV2');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_SERE_SERV.MUST_BE_ACCEPTED_BEFORE_SETING_NO_EXECUTE', '0', 'Tùy chọn bắt buộc bác sỹ đồng ý trước khi chuyển trạng thái "Không thực hiện" đối với các chỉ định CLS do phòng khám chỉ định hay không' || CHR(13) || CHR(10) ||
'- 1: Chỉ cho phép chuyển trạng thái "Không thực hiện" đối với các chỉ định CLS do phòng khám chỉ định nếu được sự đồng ý của bác sỹ' || CHR(13) || CHR(10) ||
'- Khác 1: Không bắt buộc'
, 'HIS.Desktop.Plugins.Bordereau,HIS.Desktop.Plugins.RepayService');

DELETE HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ExamServiceReqExecute.IsAutoCloseAfterSolving';

UPDATE HIS_CONFIG SET DESCRIPTION = ('Tự động đóng màn hình "Xử lý khám" sau khi người dùng thực hiện xử trí hay không'|| CHR(13) || CHR(10) ||
'- 1: Tự động đóng sau khi người dùng thực hiện xử trí, bao gồm: Khám thêm, Nhập viện, Kết thúc khám, Kết thúc điều trị (kể cả trong trường hợp người dùng xử trí kết thúc điều trị trên màn hình "Kê đơn")'|| CHR(13) || CHR(10) ||
'- Khác 1: Không tự động đóng') WHERE KEY = 'HIS.Desktop.Plugins.ExamServiceReqExecute.AutoExitAfterFinish';

UPDATE HIS_CONFIG SET
DESCRIPTION = 'Khai báo thông tin gom nhóm chi tiết hóa đơn điện tử. Giá trị khai báo tại key có dạng'|| CHR(13) || CHR(10) || 
'[{"Display":"Đồng chi trả BH {0}%","IsBHYT":1,"NumOrder":0},{"Display":"","ServiceCodes":"","ServiceTypeCodes":"","IsSplit":0,"NumOrder":0},{"Display":"","ServiceCodes":"","ServiceTypeCodes":"","IsSplit":0,"NumOrder":0},...]' || CHR(13) || CHR(10) || 
'Với thông tin' || CHR(13) || CHR(10) || 
'Display : nội dung hiển thị lên trên hóa đơn điện tử' || CHR(13) || CHR(10) || 
'ServiceCodes: Danh sách các mã dịch vụ sẽ được gom vào nhóm phân cách với nhau bởi dấu |' || CHR(13) || CHR(10) || 
'ServiceTypeCodes: Danh sách các loại dịch vụ sẽ được gom vào nhóm phân cách với nhau bởi dấu |' || CHR(13) || CHR(10) || 
'IsSplit: 1-hiển thị chi tiết các dịch vụ thuộc ServiceCodes hoặc ServiceTypeCodes được thiết lập. 0- gom tất cả lại và hiển thị tên theo Display' || CHR(13) || CHR(10) || 
'IsBHYT: 1 gom nhóm tất cả dịch vụ theo đối tượng thanh toán là BHYT' || CHR(13) || CHR(10) || 
'HeinServiceTypeCodes: Danh sách các loại dịch vụ BHYT sẽ được gom vào nhóm phân cách nhau bởi dấu |' || CHR(13) || CHR(10) || 
'NumOrder: Thứ tự hiển thị' || CHR(13) || CHR(10) || 
'Sau khi gom nhóm các dịch vụ theo cấu hình nếu vẫn còn dịch vụ thì sẽ hiển thị chi tiết các dịch vụ.'
WHERE
KEY ='HIS.Desktop.Plugins.Library.ElectronicBill.Template.Detail';

COMMIT;