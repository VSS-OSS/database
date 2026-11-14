INSERT INTO HIS_CONFIG (KEY, DESCRIPTION) VALUES ('HIS.Desktop.VPLUS_CUSTOMER_INFO',
'ID/STT, tên của khách hàng, STT sản phẩm khai báo trên phần mềm V+' || CHR(13) || CHR(10) ||
'Ngăn cách nhau bằng dấu ";"');

INSERT INTO HIS_CONFIG (KEY, DESCRIPTION) VALUES ('HIS.Desktop.Plugins.Library.ElectronicBill.BuyerNameOption',
'Cho phép khai báo các thông tin gắn kèm với tên của người mua trên hóa đơn điện tử. Cấu hình cho phép khai báo nhiều key' || CHR(13) || CHR(10) ||
'Cho phép khai báo các key với giá trị tương ứng' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'%YOB%: Năm sinh (4 ký tự năm sinh)' || CHR(13) || CHR(10) ||
'%AGE%: Tuổi (tuổi giống key trên mẫu <#FlFuncCalculateAge(<#DOB;>;tuổi;tháng tuổi;ngày tuổi;giờ tuổi)>)' || CHR(13) || CHR(10) ||
'%TREATMENT_CODE%: Mã hồ sơ điều trị' || CHR(13) || CHR(10) ||
'%PATIENT_CODE%: Mã bệnh nhân' || CHR(13) || CHR(10) ||
'%CURRENT_ROOM_DEPARTMENT%: Khoa/phòng hiện tại của hồ sơ. cùng thông tin khoa/phòng tại chức năng "Viện phí"' || CHR(13) || CHR(10) ||
'%PATIENT_TYPE_NAME%: Đối tượng bệnh nhân.' || CHR(13) || CHR(10) ||
'%TREATMENT_TYPE_NAME%: Diện điều trị.' || CHR(13) || CHR(10) ||
'%IN_TIME%: Thời gian vào viện' || CHR(13) || CHR(10) ||
'%OUT_TIME%: Thời gian ra viện' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||

'VD: muốn hiển thị mã bệnh nhân và năm sinh sau tên bệnh nhân thì có thể điền giá trị là: %TREATMENT_CODE% %YOB%');

INSERT INTO HIS_CONFIG (KEY, DESCRIPTION) VALUES ('MOS.FHIR.SUREHIS.XML_4210_FOLDER_PATH',
'Cấu hình khai báo tên folder lưu file XML sẽ gửi sang hệ thống Pro-EMR TYT');

COMMIT;