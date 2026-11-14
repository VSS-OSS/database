ALTER TABLE HIS_SERE_SERV_BILL 
ADD (TDL_PRIMARY_PATIENT_TYPE_ID NUMBER(19) );

UPDATE HIS_CONFIG SET DESCRIPTION = 'Cho phép cấu hình chuỗi các thẻ xml bổ sung thông tin khi phát hành hóa đơn điện tử sử dụng cấu trúc XML.'|| CHR(13) || CHR(10) ||
'Giá trị cấu hình có dạng KindOfService:YOB|Customfield1:TREATMENT_CODE'|| CHR(13) || CHR(10) ||
'Trong đó: KindOfService, Customfield1 tên các thẻ trong xml sẽ được thêm vào nội dung hóa đơn <Customfield1>...</Customfield1> <KindOfService>...</KindOfService>'|| CHR(13) || CHR(10) ||
'YOB, TREATMENT_CODE là các key mà phần mềm cung cấp. Với từng hồ sơ bệnh nhân cụ thể, phần mềm sẽ thay thế các key đó bằng dữ liệu tương ứng của bệnh nhân'|| CHR(13) || CHR(10) ||
'Phần mềm cung cấp các key sau:'|| CHR(13) || CHR(10) ||
'+ YOB: Năm sinh (4 ký tự năm sinh)'|| CHR(13) || CHR(10) ||
'+ AGE: Tuổi (tuổi giống key trên mẫu <#FlFuncCalculateAge(<#DOB;>;tuổi;tháng tuổi;ngày tuổi;giờ tuổi)>)'|| CHR(13) || CHR(10) ||
'+ TREATMENT_CODE: Mã hồ sơ điều trị'|| CHR(13) || CHR(10) ||
'+ PATIENT_CODE: Mã bệnh nhân'|| CHR(13) || CHR(10) ||
'+ CURRENT_ROOM_DEPARTMENT: Khoa/phòng hiện tại của hồ sơ. cùng thông tin khoa/phòng tại chức năng "Viện phí"'|| CHR(13) || CHR(10) ||
'+ PATIENT_TYPE_NAME: Đối tượng bệnh nhân.'|| CHR(13) || CHR(10) ||
'+ TREATMENT_TYPE_NAME: Diện điều trị.'|| CHR(13) || CHR(10) ||
'+ HEIN_CARD_NUMBER: Số thẻ BHYT cuối cùng của hồ sơ'|| CHR(13) || CHR(10) ||
'+ DOB_STR: Ngày tháng năm sinh của bệnh nhân định dạng dd/MM/yyyy'|| CHR(13) || CHR(10) ||
'Nếu key giá trị chưa được phần mềm cung cấp thì nội dung xml sẽ giữ nguyên phần giá trị do người dùng khai báo.'
where key ='HIS.Desktop.Plugins.Library.ElectronicBill.XmlInvoicePlus';

UPDATE HIS_CONFIG SET DESCRIPTION = 'Khai báo thông tin gom nhóm chi tiết hóa đơn điện tử. Giá trị khai báo tại key có dạng'|| CHR(13) || CHR(10) ||
'[{"Display":"Đồng chi trả BH {0}%","IsBHYT":1,"NumOrder":0},{"Display":"","ServiceCodes":"","ServiceTypeCodes":"","IsSplit":0,"NumOrder":0},{"Display":"","ServiceCodes":"","ServiceTypeCodes":"","IsSplit":0,"NumOrder":0},...]'|| CHR(13) || CHR(10) ||
'Với thông tin'|| CHR(13) || CHR(10) ||
'Display : nội dung hiển thị lên trên hóa đơn điện tử'|| CHR(13) || CHR(10) ||
'Unit : đơn vị tính'|| CHR(13) || CHR(10) ||
'ServiceCodes: Danh sách các mã dịch vụ sẽ được gom vào nhóm phân cách với nhau bởi dấu |'|| CHR(13) || CHR(10) ||
'ParentServiceCodes: Danh sách các mã dịch vụ cha sẽ được gom vào nhóm phân cách nhau bởi dấu |'|| CHR(13) || CHR(10) ||
'ServiceTypeCodes: Danh sách các loại dịch vụ sẽ được gom vào nhóm phân cách với nhau bởi dấu |'|| CHR(13) || CHR(10) ||
'HeinServiceTypeCodes: Danh sách các loại dịch vụ BHYT sẽ được gom vào nhóm phân cách nhau bởi dấu |'|| CHR(13) || CHR(10) ||
'NumOrder: Thứ tự duyệt dữ liệu'|| CHR(13) || CHR(10) ||
'IsSplit: 1-hiển thị chi tiết các dịch vụ thuộc ServiceCodes hoặc ServiceTypeCodes được thiết lập. 0- gom tất cả lại và hiển thị tên theo Display'|| CHR(13) || CHR(10) ||
'IsBHYT: 1 gom nhóm tất cả dịch vụ theo đối tượng thanh toán là BHYT'|| CHR(13) || CHR(10) ||
'IsSplitBhytPrice: tách chi phí bệnh nhân tự trả(phụ thu) ra khỏi chi phí đồng chi trả BHYT nếu có.'|| CHR(13) || CHR(10) ||
'PatientTypeCodes: Danh sách các đối tượng thanh toán sẽ được gom vào nhóm phân cách với nhau bởi dấu |'|| CHR(13) || CHR(10) ||
'Stt: Thứ tự hiển thị trên hóa đơn.'|| CHR(13) || CHR(10) ||
'Sau khi gom nhóm các dịch vụ theo cấu hình nếu vẫn còn dịch vụ thì sẽ hiển thị gom thành nhóm “Dịch vụ khác”.'
 where key ='HIS.Desktop.Plugins.Library.ElectronicBill.Template.Detail';
