INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.Register.IsRequiredPriorityTypeInCaseOfCheckingPriority', '0', 
('- 1: Ở màn hình "Tiếp đón 2", bắt buộc chọn "Trường hợp ưu tiên" nếu checkbox "Ưu tiên" được check'
|| CHR(13) || CHR(10) ||
'- Khác 1: Không bắt buộc'
)
, 'HIS.Desktop.Plugins.RegisterV2');


INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.AssignService.AllowShowingAnapathology', '0', 
('- 1: Cho phép chỉ định dịch vụ loại "Giải phẫu bệnh" trong màn hình chỉ định dịch vụ kỹ thuật'
|| CHR(13) || CHR(10) ||
'- Khác 1: Không cho phép'
)
, 'HIS.Desktop.Plugins.AssignService');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.Register.SetDefaultRequestRoomByExamRoomWhenAssigningService', '0', 
('- 1: Nếu thực hiện chỉ định dịch vụ kỹ thuật ở màn hình tiếp đón thì mặc định hiển thị phòng chỉ định theo phòng khám do người dùng chọn khi đăng ký khám.'
|| CHR(13) || CHR(10) ||
'- Khác 1: Mặc định theo phòng mà người dùng đang làm việc'
)
, 'HIS.Desktop.Plugins.AssignService,HIS.Desktop.Plugins.Register,HIS.Desktop.Plugins.RegisterV2');

DELETE FROM HIS_CONFIG WHERE KEY IN ('MOS.SMS_MARCHENT.MARCHENT_CODE','MOS.SMS_MARCHENT.SERCURITY_CODE');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.SMS.MERCHANT_CODE', '', 'Mã tổ chức thực hiện nhắn tin, do hệ thống cổng SMS cấp', null);

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.SMS.SECURITY_CODE', '', 'Mã bí mật của tổ chức thực hiện nhắn tin, do hệ thống cổng SMS cấp', null);

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.SMS.SUBCLINICAL_RESULT_NOTIFY.REQUEST_ROOM_CODE', '', 'Khai báo danh sách các mã phòng ngăn cách bởi dấu phẩy. Hệ thống chỉ thực hiện nhắn tin thông báo có kết quả CLS cho các y lệnh do các phòng này chỉ định. Nếu không khai báo thì sẽ nhắn tin toàn bộ', null);

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.SMS.SUBCLINICAL_RESULT_NOTIFY.START_TIME', '', 'Khai báo thời điểm bắt đầu thực hiện nhắn tin thông báo có kết quả CLS. Khai báo dưới định dạng: yyyyMMddhhmmss. Lưu ý: bắt buộc phải khai báo cấu hình này mới cho phép kích hoạt tính năng nhắn tin thông báo SMS có kết quả CLS', null);

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.SMS.SUBCLINICAL_RESULT_NOTIFY.DAY_NUM', '', ('Khai báo số ngày giới hạn cho phép nhắn tin tính từ thời điểm ra y lệnh. Giá trị khai báo là số nguyên lớn hơn hoặc bằng 0'
|| CHR(13) || CHR(10) ||
' Ví dụ: Nếu khai báo giá trị là 2, thì chỉ thực hiện nhắn tin cho các y lệnh có kết quả với thời gian chỉ định trong khoảng từ 2 ngày trở về trước đến thời điểm hiện tại'
), null);

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION) 
SELECT 'MOS.SMS.SUBCLINICAL_RESULT_NOTIFY.MESSAGE_FORMAT', '', ('Khai báo định dạng nội dung tin nhắn thông báo có kết quả CLS đến bệnh nhân. Hệ thống hỗ trợ các key sau:'
|| CHR(13) || CHR(10) ||
' - <#PATIENT_NAME;>: Họ tên bệnh nhân'
|| CHR(13) || CHR(10) ||
' - <#AGE;>: Tuổi bệnh nhân'
|| CHR(13) || CHR(10) ||
' - <#SERVICE_REQ_TYPE_NAME;>: Tên loại y lệnh'
|| CHR(13) || CHR(10)
|| CHR(13) || CHR(10) ||
' Ví dụ có thể khai báo như sau: '
|| CHR(13) || CHR(10) ||
'"Thong Bao: Benh nhan <#PATIENT_NAME;> <#AGE;> da co ket qua <#SERVICE_REQ_TYPE_NAME;>"'
|| CHR(13) || CHR(10)
|| CHR(13) || CHR(10) ||
'Lưu ý: Định dạng tin nhắn này cần đăng ký với nhà mạng')
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.SMS.SUBCLINICAL_RESULT_NOTIFY.MESSAGE_FORMAT');

commit;
