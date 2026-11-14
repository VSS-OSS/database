UPDATE HIS_CONFIG SET DESCRIPTION = ('Cho phép cấu hình tham số truyền vào URL khi gọi sang web "Y bạ điện tử" (xem thêm cấu hình hệ thống: "HIS.Desktop.EhrViewer.LinkAddress")' || CHR(13) || CHR(10) || CHR(13) || CHR(10) || 
'Chuỗi tham số có dạng: DiaChi=<#ADDRESS;>' || '&' || 'MaBN=<#PATIENT_CODE;>' || CHR(13) || CHR(10) || CHR(13) || CHR(10) || 
'Trong đó: <#ADDRESS;>, <#PATIENT_CODE;> là các key mà phần mềm cung cấp. Với từng hồ sơ bệnh nhân cụ thể, phần mềm sẽ thay thế các key đó bằng dữ liệu tương ứng của bệnh nhân' || CHR(13) || CHR(10) || CHR(13) || CHR(10) || 
'Phần mềm cung cấp các key sau:' || CHR(13) || CHR(10)  || 
'+ <#COMMUNE_NAME;>: Tên xã của bệnh nhân' || CHR(13) || CHR(10) || 
'+ <#DISTRICT_NAME;>: Tên huyện của bệnh nhân' || CHR(13) || CHR(10) || 
'+ <#PROVINCE_NAME;>: Tên tỉnh của bệnh nhân' || CHR(13) || CHR(10) || 
'+ <#GENDER_CODE;>: Mã giới tính của bệnh nhận. Nam: 1; Nữ: 2; Không xác định: 3' || CHR(13) || CHR(10) || 
'+ <#PATIENT_NAME;>: Họ tên bệnh nhân' || CHR(13) || CHR(10) || 
'+ <#DOB;>: Ngày sinh bệnh nhân theo định dạng yyyymmdd (vd: nếu sinh ngày 10/03/1987 thì truyền lên 19870210)' || CHR(13) || CHR(10) || 
'+ <#CMND_NUMBER;>: Số CMND của bệnh nhân' || CHR(13) || CHR(10) || 
'+ <#HEIN_CARD_NUMBER;>: Số thẻ BHYT của bệnh nhân' || CHR(13) || CHR(10) || 
'+ <#PHONE;>: Số điện thoại của bệnh nhân' || CHR(13) || CHR(10) || 
'+ <#HEIN_CARD_NUMBER;>: Số thẻ BHYT của bệnh nhân' || CHR(13) || CHR(10) || 
'+ <#HEIN_MEDI_ORG_CODE;>: Mã nơi KCB ban đầu trên thẻ BHYT của bệnh nhân' || CHR(13) || CHR(10) || 
'+ <#CURRENT_HEIN_MEDI_ORG_CODE;>: Mã nơi KCB ban đầu của bệnh viện tương ứng với cơ sở người dùng đang làm việc' || CHR(13) || CHR(10) || 
'+ <#CARD_CODE;>: Số thẻ khám chữa bệnh thông minh của bệnh nhân' || CHR(13) || CHR(10) || 
'+ <#REGISTER_CODE;>: Mã MS của bệnh nhân' || CHR(13) || CHR(10) || 
'+ <#REQ_CODE;>: Nếu có mã MS thì lấy mã MS, nếu không có mã MS thì lấy số thẻ khám chữa bệnh thông minh của bệnh nhân'),
DEFAULT_VALUE = ('DiaChi=<#COMMUNE_NAME;>, <#DISTRICT_NAME;>, <#PROVINCE_NAME;>' || '&' || 'GioiTinh=1' || '&' || 'HoTen=<#PATIENT_NAME;>' || '&' || 'NgaySinh=<#DOB;>' || '&' || 'SoCMND=<#CMND_NUMBER;>' || '&' || 'SoTheBHYT=<#HEIN_CARD_NUMBER;>' || '&' || 'SoDienThoai=<#PHONE;>' || '&' || 'MaDangKy=<#REQ_CODE;>' || '&' || 'MaCSKB=<#CURRENT_HEIN_MEDI_ORG_CODE;>')
WHERE KEY = 'HIS.Desktop.EhrViewer.Base64UrlParamInput';

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION, module_links) VALUES ('HIS.Desktop.Plugins.Library.ElectronicBill.XmlInvoicePlus',null,'Cho phép cấu hình chuỗi các thẻ xml bổ sung thông tin khi phát hành hóa đơn điện tử sử dụng cấu trúc XML.' || CHR(13) || CHR(10) ||
'Giá trị cấu hình có dạng KindOfService:YOB|Customfield1:TREATMENT_CODE' || CHR(13) || CHR(10) ||
'Trong đó:' || CHR(13) || CHR(10) ||
'KindOfService, Customfield1 tên các thẻ trong xml sẽ được thêm vào nội dung hóa đơn <Customfield1>...</Customfield1> <KindOfService>...</KindOfService>' || CHR(13) || CHR(10) ||
'YOB, TREATMENT_CODE là các key mà phần mềm cung cấp. Với từng hồ sơ bệnh nhân cụ thể, phần mềm sẽ thay thế các key đó bằng dữ liệu tương ứng của bệnh nhân' || CHR(13) || CHR(10) ||
'Phần mềm cung cấp các key sau:' || CHR(13) || CHR(10) ||
'+ YOB: Năm sinh (4 ký tự năm sinh)' || CHR(13) || CHR(10) ||
'+ AGE: Tuổi (tuổi giống key trên mẫu <#FlFuncCalculateAge(<#DOB;>;tuổi;tháng tuổi;ngày tuổi;giờ tuổi)>)' || CHR(13) || CHR(10) ||
'+ TREATMENT_CODE: Mã hồ sơ điều trị' || CHR(13) || CHR(10) ||
'+ PATIENT_CODE: Mã bệnh nhân' || CHR(13) || CHR(10) ||
'+ CURRENT_ROOM_DEPARTMENT: Khoa/phòng hiện tại của hồ sơ. cùng thông tin khoa/phòng tại chức năng "Viện phí"' || CHR(13) || CHR(10) ||
'+ PATIENT_TYPE_NAME: Đối tượng bệnh nhân.' || CHR(13) || CHR(10) ||
'+ TREATMENT_TYPE_NAME: Diện điều trị.' || CHR(13) || CHR(10) ||
'Nếu key giá trị chưa được phần mềm cung cấp thì nội dung xml sẽ giữ nguyên phần giá trị do người dùng khai báo.' || CHR(13) || CHR(10) ||
'Sửa thư viện xuất hóa đơn điện tử bô xung sử lý đổi với hóa đơn VNPT'
,',HIS.Desktop.Plugins.TransactionBill,HIS.Desktop.Plugins.Transaction,HIS.Desktop.Plugins.TransactionBillTwoInOne,HIS.Desktop.Plugins.TransactionEInvoice,HIS.Desktop.Plugins.EInvoiceCreate,HIS.Desktop.Plugins.ElectronicBillTotal');

COMMIT;