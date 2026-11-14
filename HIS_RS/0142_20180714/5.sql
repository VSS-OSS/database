INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES  ('HIS_EXP_MEST.EXP_MEST_TYPE.BCS.IS_ALLOW_AUTO_APPROVE_LESS_THAN_REQUEST','0','Cấu hình khi tự động duyệt phiếu bù sơ số thì có cho phép số lượng duyệt nhỏ hơn số lượng yêu cầu hay không
1 : cho phép
0 : Không cho phép');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES  ('HIS.Desktop.Plugins.Library.Bordereau.PrintDefaultMpsReplace','','Hiện tại mặc định in bảng kê ở xử lý khám hoặc kết thúc điều trị tự động in bảng kê Mps000120, Mps000121, Mps000122, Mps000123
Muốn thay thế mã khác thì nhập giá trị theo cấu trúc :
Mps cũ 1 ->Mps mới 1 | Mps cũ 2-> Mps mới 2');

INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('3', 'HIS.Desktop.Plugins.RegisterV2'); --lỗi đã tồn tại ko sao
