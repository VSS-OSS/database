INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) VALUES  ('HIS.Desktop.Plugins.AssignPrescription.OnlyDisplayMediMateIsBusiness',1,'','1: Chỉ hiển thị thuốc/vật tư kinh doanh
khác 1: Hiển thị toàn bộ thuốc/vật tư');

INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) VALUES  ('HIS.HIS_ICD_SERVICE.HAS_CHECK','2','0','0 (hoặc ko khai báo): Không kiểm tra 
+ 1: Có kiểm tra dịch vụ đã yêu cầu có nằm trong danh sách đã được cấu hình tương ứng với ICD của bệnh nhân hay không. Nếu tồn tại dịch vụ không được cấu hình thì hiển thị thông báo và không cho lưu.
+ 2: Có kiểm tra, nhưng chỉ hiển thị cảnh báo, và hỏi "Bạn có muốn tiếp tục không". Nếu người dùng chọn "OK" thì vẫn cho phép lưu');

INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) VALUES  ('HIS.HIS_ICD_SERVICE.ALLOW_UPDATE','1','','1: Cho phép người dùng cập nhật cấu hình HIS_ICD_SERVICE khi chỉ định dịch vụ/kê đơn
- 0: Không cho phép người dùng cập nhật cấu hình HIS_ICD_SERVICE khi chỉ định dịch vụ/kê đơn');

INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) VALUES  ('HIS.Desktop.Plugins.TransactionRepay.IsNotBill','','0','Cảnh báo hoàn ứng nội trú khi chưa thanh toán đủ chi phí.
Giá trị:
0 (hoặc không khai báo): không kiểm tra theo cấu hình này.
1: Có cảnh báo nhưng vẫn cho hoàn ứng
2. Có cảnh báo và không cho hoàn ứng');

INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) VALUES  ('HIS.DESKTOP.LIBRARY.ELECTRONIC_BILL.CONFIG','','','- VNPT:

VNPT|Account|ACPass|Username|pass|Pattern|Serial|Convert|ServiceTypeTest

+ Account/ACPass: Tài khoản được cấp phát cho nhân viên gọi lệnh phát hành hóa đơn
+ Username/pass: Tài khoản được cấp phát cho khách hàng để gọi service.
+ convert: Mặc định là 0, 0 – Không cần convert từ TCVN3 sang Unicode. 1- Cần convert từ TCVN3 sang Unicode
+ ServiceTypeTest : 1- Trỏ đến service test

- VIETSENS (Đang đợi chốt)
VIETSENS|Địa chỉ service|Tài khoản|Mật khẩu');