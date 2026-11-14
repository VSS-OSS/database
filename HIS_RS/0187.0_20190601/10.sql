INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.PHIEU_CONG_KHAI_THUOC.DAY_SIZE','10','Cấu hình số lượng ngày tối đa hiển thị 1 trang tại phiếu công khai dịch vụ (Mps000225, Mps000303)');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('MOS.HIS_SERVICE_REQ.IS_NOT_ALLOWING_EXPEND_WITHOUT_HAVING_PARENT','0','Cho phép kê thuốc, vật tư là hao phí nếu đơn thuốc đính kèm trong 1 dịch vụ khác (không có dịch vụ đính kèm thì không được hao phí)
0: Không quản lý
1: chỉ cho phép hao phí nếu kê đơn có đính kèm');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('MOS.HIS_SERVICE_REQ.ALLOW_ONLY_ADMIN_UNFINISH_EXAM_WHICH_BEFORE_HOSPITALIZATION','1','1: Chỉ cho phép tài khoản quản trị mới được phép hủy kết thúc các y lệnh khám được chỉ định trước khi BN nhập viện. Khác 1: không chặn');
update his_config set description = '- VNPT: VNPT|Username|pass|Pattern|Serial|Convert|ServiceTypeTest
+ Username/pass: Tài khoản được cấp phát cho khách hàng để gọi service.
+ convert: Mặc định là 0, 0 – Không cần convert từ TCVN3 sang Unicode. 1- Cần convert từ TCVN3 sang Unicode
+ ServiceTypeTest : 1- Trỏ đến service test
- VIETSENS: VIETSENS|Địa chỉ service|Tài khoản|Mật khẩu
- BKAV: BKAV|PartnerGUID|PartnerToken|Mode
Thông tin do bên BKAV cung cấp
-VETTEL: VIETEL|Địa chỉ webservice'  where key = 'HIS.DESKTOP.LIBRARY.ELECTRONIC_BILL.CONFIG';