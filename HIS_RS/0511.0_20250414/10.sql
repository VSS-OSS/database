UPDATE HIS_CONFIG SET 
DESCRIPTION =  
'Cấu hình tự động điền thông tin đơn vị'|| CHR(13) || CHR(10) ||
'- 1: Tự động điền đơn vị là tên bênh nhân khi không có thông tin.' || CHR(13) || CHR(10) ||
'- 2: Thông tin đơn vị là thông tin khoa phòng của hồ sơ. Cùng thông tin khoa/phòng tại chức năng "Viện phí"' || CHR(13) || CHR(10) ||
'- Khác 1,2: Không tự động điền'
WHERE KEY = 'HIS.Desktop.Plugins.TransactionBill.ElectronicBill.AutoFill.BuyerOrganizationOption';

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
'+ CCCD_NUMBER: Số CCCD'|| CHR(13) || CHR(10) ||
'+ CMND_NUMBER: Số CMND'|| CHR(13) || CHR(10) ||
'Nếu key giá trị chưa được phần mềm cung cấp thì nội dung xml sẽ giữ nguyên phần giá trị do người dùng khai báo.'
where key ='HIS.Desktop.Plugins.Library.ElectronicBill.XmlInvoicePlus';

COMMIT;