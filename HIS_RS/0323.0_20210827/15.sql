INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('XML.EXPORT.4210.GAY_TE_OPTION','1','Tùy chọn để cho phép xử lý gắn thêm "GT" vào mã, "gây tên" vào tên của dịch vụ phẫu thuật có sử dụng thuốc/vật tư gây tê hay không'  || CHR(13) || CHR(10) ||
'- 1: Có'  || CHR(13) || CHR(10) ||
'- 2: Không (viện tự khai báo danh mục để có thêm "GT" ở mã, và "gây tê" ở tên)','HIS.Desktop.Plugins.ExportXmlQD4210');


UPDATE HIS_CONFIG SET KEY = 'MOS.HIS_SERVICE_REQ.CHANGING_EXAM_OPTION', 
DESCRIPTION = 'Cấu hình tùy chọn sửa yêu cầu khám' || CHR(13) || CHR(10)  || CHR(13) || CHR(10) ||
'- 0: Luôn tạo ra yêu cầu khám mới (có mã mới)và cập nhật lại yêu cầu cũ thành "không thực hiện". Chỉ cho phép thực hiện khi yêu cầu khám chưa được thanh toán/tạm ứng' || CHR(13) || CHR(10)  || CHR(13) || CHR(10) ||
'- 1: Không tạo ra yêu cầu mới nếu đối tượng thanh toán không phải là BHYT và công khám mới có cùng giá với công khám cũ (vẫn cho thực hiện trong trường hợp đã thanh toán/tạm ứng). Nếu đối tượng thanh toán là BHYT hoặc công khám mới có giá khác với công khám cũ thì sẽ xử lý tương tự tùy chọn 3 (tạo yêu cầu mới và chỉ cho phép thực hiện nếu chưa thanh toán/tạm ứng)' || CHR(13) || CHR(10)  || CHR(13) || CHR(10) ||
'- 2: Không tạo ra yêu cầu mới. Chỉ cho phép thực hiện nếu chưa được thanh toán/tạm ứng'
 WHERE KEY = 'MOS.HIS_SERVICE_REQ.ALLOW_CHANGING_PAID_EXAM_IF_NOT_BHYT_AND_SAME_PRICE';
 
 
UPDATE HIS_CONFIG SET DESCRIPTION = 'Có cho phép sửa các y lệnh đã được bắt đầu hay không.'|| CHR(13) || CHR(10)  || CHR(13) || CHR(10) ||
'- 1: Cho phép với tất cả các loại y lệnh' || CHR(13) || CHR(10) ||
'- 2: Chỉ cho phép với yêu cầu khám' || CHR(13) || CHR(10) ||
'- Giá trị khác: Không cho phép'
 WHERE KEY = 'MOS.HIS_SERVICE_REQ.ALLOW_MODIFYING_OF_STARTED';
 
UPDATE HIS_CONFIG SET VALUE = '0' WHERE KEY = 'MOS.HIS_SERVICE_REQ.ALLOW_MODIFYING_OF_STARTED' AND CAST(VALUE AS VARCHAR2(1)) = '2';

COMMIT;