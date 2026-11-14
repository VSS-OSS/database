INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_SERVICE_REQ.CHECK_SIMULTANEITY_OPTION', '0', 
'Cấu hình cho phép kiểm tra (cảnh báo hoặc chặn) đối với trường hợp cùng một bệnh nhân/bác sỹ có có tham gia hai phẫu thuật thủ thuật thực hiện đồng thời.' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 0: Không kiểm tra' || CHR(13) || CHR(10) ||
'- 1: Chặn không cho phép cùng một bệnh nhân/bác sỹ có có tham gia hai phẫu thuật thủ thuật thực hiện đồng thời' || CHR(13) || CHR(10) ||
'- 2: Cảnh báo nếu cùng một bệnh nhân/bác sỹ có có tham gia hai phẫu thuật thủ thuật thực hiện đồng thời'
, 'HIS.Desktop.Plugins.SurgServiceReqExecute');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('XML.EXPORT.4210.XML4.DATA_OPTION', '', 
'Cấu hình tùy chọn giá trị hiển thị trên XML 4' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Ẩn các chỉ số xét nghiệm nếu không có giá trị.' || CHR(13) || CHR(10) ||
'- Khác 1: Hiển thị tất cả chỉ số.'
, 'HIS.Desktop.Plugins.ExportXmlQD4210');


INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.FormClosingOption', null, 'Tùy chọn xử lý khi đóng các chức năng trên phần mềm HIS, phục vụ việc tối ưu hiệu năng - giải phòng bộ nhớ'|| CHR(13) || CHR(10) ||
'- 1: Chỉ ẩn xuống dưới dạng minimize, khi mở lại sẽ show lên chứ không đóng hẳn' || CHR(13) || CHR(10) ||
'- Khác: Xử lý như cũ, đóng hẳn popup form'
, '');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.FormClosingOption.ModuleLinkApply', null, 'Cấu hình khai báo các chức năng cho phép bật option xử lý khi đóng các chức năng trên phần mềm HIS, phục vụ việc tối ưu hiệu năng - giải phòng bộ nhớ'|| CHR(13) || CHR(10) ||
'- Có giá trị: Các modulelink ngăn cách bằng dấu phẩy ",". Các chức năng được khai báo mới cho phép bật option này, các chức năng không được khai báo mặc định tắt option' || CHR(13) || CHR(10) ||
'- Rỗng: Tắt option'
, '');

COMMIT;