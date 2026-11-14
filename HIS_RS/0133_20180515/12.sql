INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) VALUES  ('HIS.Desktop.Plugins.TreatmentLog.CheckCashierRoom','','1','1: Cho phép phòng thu ngân sửa dòng thời gian
khác 1: Không cho phép phòng thu ngân sửa dòng thời gian');

update his_config set description = '- VNPT: VNPT|Username|pass|Pattern|Serial|Convert|ServiceTypeTest
+ Username/pass: Tài khoản được cấp phát cho khách hàng để gọi service.
+ convert: Mặc định là 0, 0 – Không cần convert từ TCVN3 sang Unicode. 1- Cần convert từ TCVN3 sang Unicode
+ ServiceTypeTest : 1- Trỏ đến service test
- VIETSENS: VIETSENS|Địa chỉ service|Tài khoản|Mật khẩu
- BKAV: BKAV|PartnerGUID|PartnerToken|Mode
Thông tin do bên BKAV cung cấp' where key = 'HIS.DESKTOP.LIBRARY.ELECTRONIC_BILL.CONFIG';

--cau insert nay bi loi uk (du lieu da ton tai) --> khong sao ca
INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) VALUES  ('MOS.HIS_PRESCRIPTION.MUST_EXPORT_BEFORE_FINISHING_WITH_STAY_IN_PATIENT','','1','1: bắt buộc xuất hết thuốc trước khi kết thúc điều trị đối với BN điều trị nội trú/ngoại trú
khác 1: Không bắt buộc xuất hết thuốc trước khi kết thúc điều trị đối với BN điều trị nội trú/ngoại trú');

INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) VALUES  ('MOS.HIS_TREATMENT.FINISH_TIME_NOT_GREATER_THAN_CURRENT_TIME','','1','1: Không cho phép kết thúc điều trị lớn hơn thời gian hiện tại  0: Cho phép kết thúc điều trị lớn hơn thời gian hiện tại');

INSERT INTO HIS_ROOM_TYPE_MODULE (ROOM_TYPE_ID, MODULE_LINK) VALUES (4,'HIS.Desktop.Plugins.CoTreatmentList');
INSERT INTO HIS_ROOM_TYPE_MODULE (ROOM_TYPE_ID, MODULE_LINK) VALUES (2,'HIS.Desktop.Plugins.DispenseMedicine');
INSERT INTO HIS_ROOM_TYPE_MODULE (ROOM_TYPE_ID, MODULE_LINK) VALUES (1,'HIS.Desktop.Plugins.SampleCollectionRoom');