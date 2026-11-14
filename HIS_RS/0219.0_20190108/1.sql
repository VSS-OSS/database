 WHENEVER SQLERROR EXIT FAILURE
 
 INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES('MOS.HIS_TRANSACTION.ALLOW_UPDATE_ACCOUNT_BOOK', '0', '1: Cho phép sửa thông tin sổ thu chi và số chứng từ khi sửa thông tin giao dịch.', 'HIS.Desktop.Plugins.TransactionInfoEdit');
 
 INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('EMR.EMR_SIGN.SIGN_DISPLAY_OPTION','2','Bổ sung Cấu hình hệ thống EMR:"EMR.EMR_SIGN.SIGN_DISPLAY_OPTION": "1: Chỉ hiển thị thông tin ký (người ký, thời gian ký, ...), không hiển thị ảnh chữ ký. 2: Chỉ hiển thị hiển thị ảnh chữ ký, không thông tin ký (người ký, thời gian ký, ...). 3: Không hiển thị (cả thông tin ký và ảnh chữ ký). Khác: Hiển thị cả thông tin ký và ảnh chữ ký"- Khi xử lý ký, căn cứ vào thông tin của hệ thống HIS truyền vào và thông tin cấu hình để hiển thị. Cụ thể:+ Nếu hệ thống HIS có truyền tùy chọn hiển thị thì sẽ hiển thị theo tùy chọn của hệ thống HIS truyền vào.','');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('1: Cho phép sửa thông tin sổ thu chi và số chứng từ khi sửa thông tin giao dịch.','0','1: Cho phép sửa thông tin sổ thu chi và số chứng từ khi sửa thông tin giao dịch.','HIS.Desktop.Plugins.TransactionList');
UPDATE HIS_CONFIG SET DESCRIPTION = '0 (hoặc ko khai báo): Không kiểm tra
1: Có kiểm tra dịch vụ đã yêu cầu có nằm trong danh sách đã được cấu hình tương ứng với ICD của bệnh nhân hay không. Nếu tồn tại dịch vụ không được cấu hình thì hiển thị thông báo và không cho lưu.
2: Có kiểm tra, nhưng chỉ hiển thị cảnh báo, và hỏi ""Bạn có muốn tiếp tục không"". Nếu người dùng chọn ""OK"" thì vẫn cho phép lưu
3: Kiểm và và hiển thị các chẩn đoán phù hợp để người dùng chọn bổ sung vào y lệnh' WHERE KEY = 'HIS.HIS_ICD_SERVICE.HAS_CHECK';

