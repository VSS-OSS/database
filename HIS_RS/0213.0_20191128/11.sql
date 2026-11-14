
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('3', 'HIS.Desktop.Plugins.KskContractTestResultPrint');
--------------------------------------------------------
--bi unique constraint thi khong sao
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.ApplyRestoreLayout.ModuleLinks','','Danh sách module cho phép restore trạng thái các danh sách (grid, treelist) lần trước đó khi mở form','');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('MOS.HIS_SERVICE_REQ.IS_CHECKING_PERMISSION_OF_RESULTING_SUBCINICAL','0','1: Có kiểm tra quyền trả kết quả của dịch vụ CLS: chỉ cho phép người được thiết lập quyền trong chức năng "Nhân viên", mới được sửa kết quả CLS của người khác trả. 0: Không kiểm tra','');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.Register.RelativesInforOption','1','1: Các trường "Người nhà", "Quan hệ", "CMND", "Địa chỉ" đều bắt buộc nhập. 2: Chỉ bắt buộc nhập với trường "Người nhà", các trường còn lại không bắt buộc','HIS.Desktop.Plugins.RegisterV2');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('MOS.HIS_DEPARTMENT_TRAN.SHOW_REQUEST_TIME_WHEN_RECEIVING','1','1: Ở màn hình "Tiếp nhận chuyển khoa", hiển thị thời gian tiếp nhận chuyển khoa theo thời gian yêu cầu. 0: Hiển thị thời gian tiếp nhận chuyển khoa theo thời gian hiện tại','HIS.Desktop.Plugins.DepartmentTranReceive');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.AssignPrescriptionPK.IsAutoRoundUpByConvertUnitRatio','0','1: Tự động làm tròn căn cứ theo đơn vị quy đổi. Trong trường hợp kê thuốc/vật tư theo đơn vị quy đổi và tỷ lệ quy đổi > 1 , thì tự động làm tròn để tính ra số lượng theo đơn vị gốc luôn là số nguyên. 0: Không tự động','HIS.Desktop.Plugins.AssignPrescriptionPK');
delete from HIS_CONFIG where key='MOS.HIS_SERVICE_REQ.CHECKING_UNFINISH_SUBCINICAL_PERMISSION';
UPDATE HIS_CONFIG SET DESCRIPTION = 'Bắt buộc nhập nơi chuyển đến và tên bệnh chính trong trường hợp bệnh nhân đúng tuyến giới thiệu.
Giá trị 1: Bắt buộc.
Giá trị khác hoặc không khai báo: Không bắt buộc.
Giá trị 2:thì bắt buộc cả đúng tuyến hẹn khám cũng phải nhập thông tin chuyển tuyến
Giá trị 3: Nếu đối tượng BN loại là đúng tuyến giới thiệu thì bắt buộc nhập toàn bộ các thông tin chuyển đến.' WHERE KEY = 'HIS.UC.UCHein.IS_OBLIGATORY_TRANFER_MEDI_ORG';