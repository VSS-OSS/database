WHENEVER SQLERROR EXIT FAILURE


INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_DEPARTMENT_TRAN.SHOW_REQUEST_TIME_WHEN_RECEIVING', '0', '1: Ở màn hình "Tiếp nhận chuyển khoa", hiển thị thời gian tiếp nhận chuyển khoa theo thời gian yêu cầu. 0: Hiển thị thời gian tiếp nhận chuyển khoa theo thời gian hiện tại', 'HIS.Desktop.Plugins.DepartmentTranReceive');

UPDATE HIS_CONFIG SET KEY = 'MOS.HIS_SERVICE_REQ.IS_CHECKING_PERMISSION_OF_RESULTING_SUBCINICAL', DESCRIPTION = '1: Có kiểm tra quyền trả kết quả của dịch vụ CLS: chỉ cho phép người được thiết lập quyền trong chức năng "Nhân viên", mới được sửa kết quả CLS của người khác trả. 0: Không kiểm tra' WHERE KEY = 'MOS.HIS_SERVICE_REQ.CHECKING_UNFINISH_SUBCINICAL_PERMISSION';

UPDATE HIS_CONFIG SET MODULE_LINKS = 'HIS.Desktop.Plugins.AssignPrescriptionCLS,HIS.Desktop.Plugins.AssignPrescriptionYHCT,HIS.Desktop.Plugins.HisAssignBlood,HIS.Desktop.Plugins.AssignPrescriptionPK,HIS.Desktop.Plugins.AssignService,HIS.Desktop.Plugins.AssignPaan,HIS.Desktop.Plugins.AssignServiceTest' WHERE KEY = 'MOS.HIS_SERVICE_REQ.REQ_USER_MUST_HAVE_DIPLOMA';

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.Register.RelativesInforOption', '1', '1: Các trường "Người nhà", "Quan hệ", "CMND", "Địa chỉ" đều bắt buộc nhập. 2: Chỉ bắt buộc nhập với trường "Người nhà", các trường còn lại không bắt buộc', 'HIS.Desktop.Plugins.RegisterV2');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.ServiceReq.PrintOption.IsUsingDifferenceTempForDifferenceSubTypes', '0', '1: Khi in các phiếu chỉ định DVKT, sử dụng các biểu mẫu khác nhau nếu các phiếu chỉ định thuộc các "nhóm con" khác nhau. 0: Dùng chung biểu mẫu', 'HIS.Desktop.Plugins.AssignService,HIS.Desktop.Plugins.ServiceReqList');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.Register.IsShowingExamRoomInArea', '0', '1: Chỉ hiển thị các phòng khám cùng khu mà người dùng đang làm việc. 0: Không lọc theo khu', 'HIS.Desktop.Plugins.RegisterV2');

INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.AssignPrescriptionPK.IsAutoRoundUpByConvertUnitRatio', '0', '1: Tự động làm tròn căn cứ theo đơn vị quy đổi. Trong trường hợp kê thuốc/vật tư theo đơn vị quy đổi và tỷ lệ quy đổi > 1 , thì tự động làm tròn để tính ra số lượng theo đơn vị gốc luôn là số nguyên. 0: Không tự động', 'HIS.Desktop.Plugins.AssignPrescriptionPK');