INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('2', 'HIS.Desktop.Plugins.PackingMaterial');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('2', 'HIS.Desktop.Plugins.MaterialUseCount');

update his_config set description = '- VNPT: VNPT|Username|pass|Pattern|Serial|Convert|ServiceTypeTest
+ Username/pass: Tài khoản được cấp phát cho khách hàng để gọi service.
+ convert: Mặc định là 0, 0 – Không cần convert từ TCVN3 sang Unicode. 1- Cần convert từ TCVN3 sang Unicode
+ ServiceTypeTest : 1- Trỏ đến service test
- VIETSENS: VIETSENS|Địa chỉ service|Tài khoản|Mật khẩu
- BKAV: BKAV|PartnerGUID|PartnerToken|Mode
Thông tin do bên BKAV cung cấp
-VIETTEL: VIETEL|Địa chỉ webservice
-Bộ công thương: MOIT|Địa chỉ Web|Convert'  where key = 'HIS.DESKTOP.LIBRARY.ELECTRONIC_BILL.CONFIG';

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.Desktop.IsSereServMinDurationAlert','','Cấu hình cho phép TG tối thiểu của những dịch vụ được cấu hình. Nếu set 1 DV có thời gian tối thiểu thì PM chặn không cho phép chỉ định ĐT thanh toán: BHYT và đưa ra thông báo Bạn có muốn chuyển đổi ĐT thanh toán sang VP -> Có hoặc Không -> Có: PM tự chuyển đổi ĐT thanh toán sang VP, Không: Không xử lý gì". Mặc định là #1.');