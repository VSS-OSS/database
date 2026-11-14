UPDATE HIS_CONFIG SET DESCRIPTION = 'Khai báo địa chỉ URL gọi sang web "Y bạ điện tử" khai báo theo dạng:'  || CHR(13) || CHR(10) ||
'http://ybadientu.vn/admin/hssk4210?param=<#BASE_64_PARAM;>'  || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'Trong đó:' || CHR(13) || CHR(10) || 
'+ "http://ybadientu.vn/admin/hssk4210?param=": là chuỗi text địa chỉ web Y bạ điện tử do người dùng nhập vào '|| CHR(13) || CHR(10) || 
'+ "<#BASE_64_PARAM;>": là key của phần mềm cung cấp, sẽ được phần mềm thay thế bởi giá trị mã hóa Base64 từ chuỗi giá trị được sinh ra theo key cấu hình HIS.Desktop.EhrViewer.Base64UrlParamInput'
WHERE KEY = 'HIS.Desktop.EhrViewer.LinkAddress';

UPDATE HIS_CONFIG SET VALUE = 'http://ybadientu.vn/admin/hssk4210?param=<#BASE_64_PARAM;>', DEFAULT_VALUE = 'http://ybadientu.vn/admin/hssk4210?param=<#BASE_64_PARAM;>'
WHERE KEY = 'HIS.Desktop.EhrViewer.LinkAddress';

INSERT INTO HIS_CONFIG (KEY, DESCRIPTION, MODULE_LINKS, DEFAULT_VALUE) VALUES ('HIS.Desktop.EhrViewer.Base64UrlParamInput', 'Cho phép cấu hình tham số truyền vào URL khi gọi sang web "Y bạ điện tử" (xem thêm cấu hình hệ thống: "HIS.Desktop.EhrViewer.LinkAddress")' || CHR(13) || CHR(10) || CHR(13) || CHR(10) || 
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
'+ <#CARD_CODE;>: Số thẻ khám chữa bệnh thông minh của bệnh nhân' || CHR(13) || CHR(10) || 
'+ <#REGISTER_CODE;>: Mã MS của bệnh nhân' || CHR(13) || CHR(10) || 
'+ <#REQ_CODE;>: Nếu có mã MS thì lấy mã MS, nếu không có mã MS thì lấy số thẻ khám chữa bệnh thông minh của bệnh nhân',
'HIS.Desktop.Plugins.TreatmentList', 'DiaChi=<#COMMUNE_NAME;>, <#DISTRICT_NAME;>, <#PROVINCE_NAME;>' || '&' || 'GioiTinh=1' || '&' || 'HoTen=<#PATIENT_NAME;>' || '&' || 'NgaySinh=<#DOB;>' || '&' || 'SoCMND=<#CMND_NUMBER;>' || '&' || 'SoTheBHYT=<#HEIN_CARD_NUMBER;>' || '&' || 'SoDienThoai=<#PHONE;>' || '&' || 'MaDangKy=<#REQ_CODE;>' || '&' || 'MaCSKB=<#HEIN_MEDI_ORG_CODE;>');

COMMIT;