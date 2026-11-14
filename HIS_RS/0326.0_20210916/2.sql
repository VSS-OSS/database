UPDATE HIS_CONFIG SET
DESCRIPTION = 'Khai báo thông tin gom nhóm chi tiết hóa đơn điện tử. Giá trị khai báo tại key có dạng'|| CHR(13) || CHR(10) || 
'[{"Display":"Đồng chi trả BH {0}%","IsBHYT":1,"NumOrder":0},{"Display":"","ServiceCodes":"","ServiceTypeCodes":"","IsSplit":0,"NumOrder":0},{"Display":"","ServiceCodes":"","ServiceTypeCodes":"","IsSplit":0,"NumOrder":0},...]' || CHR(13) || CHR(10) || 
'Với thông tin' || CHR(13) || CHR(10) || 
'Display : nội dung hiển thị lên trên hóa đơn điện tử' || CHR(13) || CHR(10) || 
'ServiceCodes: Danh sách các mã dịch vụ sẽ được gom vào nhóm phân cách với nhau bởi dấu |' || CHR(13) || CHR(10) || 
'ParentServiceCodes: Danh sách các mã dịch vụ cha sẽ được gom vào nhóm phân cách nhau bởi dấu |' || CHR(13) || CHR(10) || 
'ServiceTypeCodes: Danh sách các loại dịch vụ sẽ được gom vào nhóm phân cách với nhau bởi dấu |' || CHR(13) || CHR(10) || 
'HeinServiceTypeCodes: Danh sách các loại dịch vụ BHYT sẽ được gom vào nhóm phân cách nhau bởi dấu |' || CHR(13) || CHR(10) || 
'IsSplit: 1-hiển thị chi tiết các dịch vụ thuộc ServiceCodes hoặc ServiceTypeCodes được thiết lập. 0- gom tất cả lại và hiển thị tên theo Display' || CHR(13) || CHR(10) || 
'IsBHYT: 1 gom nhóm tất cả dịch vụ theo đối tượng thanh toán là BHYT' || CHR(13) || CHR(10) || 
'NumOrder: Thứ tự hiển thị' || CHR(13) || CHR(10) || 
'Sau khi gom nhóm các dịch vụ theo cấu hình nếu vẫn còn dịch vụ thì sẽ hiển thị chi tiết các dịch vụ.'
WHERE
KEY ='HIS.Desktop.Plugins.Library.ElectronicBill.Template.Detail';

COMMIT;