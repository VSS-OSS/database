INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('4','HIS.Desktop.Plugins.HisRationSum');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('4','HIS.Desktop.Plugins.HisRationSumList');
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('9','HIS.Desktop.Plugins.HisRationSumList');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('MOS.HIS_TREATMENT.BHYT.FIVE_YEAR.WARNING_OVER_SIX_MONTHS','0','Có cảnh báo tổng tiền bệnh nhân cùng chi trả lớn hơn 6 tháng lương cơ bản hay không. 1 - Có cảnh báo; 0 - Không cảnh báo. Mặc định 0','HIS.Desktop.Plugins.AssignService,HIS.Desktop.Plugins.AssignPrescriptionPK');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.AssignService.ShowDefaultExecuteRoom','0','1: Hiển thị phòng xử lý mặc định ở màn hình chỉ định dịch vụ (nếu có nhiều hơn 1 phòng thì hiển thị ưu tiên theo: cùng phòng làm việc --> cùng khoa --> cùng chi nhánh). 0: Không hiển thị mặc định','');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('EXE.WAITING_SCREEN.FONT_SIZE__MESSAGE','','Cỡ chữ của nội dung thông báo','HIS.Desktop.Plugins.CallPatientVer5');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('EXE.WAITING_SCREEN.MESSAGE','','Nội dung thông báo hiển thị trên màn hình chờ','HIS.Desktop.Plugins.CallPatientVer5');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Print.TransactionDetail_Expend','','Cấu hình in chi tiết dịch vụ có bổ sung dịch vụ hao phí hay không.1: bổ sung dịch vụ hao phí.Khác 1: không bổ sung','');
update his_config set description = 'Tùy chọn cảnh báo vượt số lượng khám BHYT trong ngày. 0: Không kiểm tra. 1: Kiểm tra và hiển thị thông báo (nhưng vẫn cho xử lý tiếp) nếu vượt quá số lượng khai báo. 2: Kiểm tra và chặn nếu vượt quá số lượng khai báo' where key = 'HIS.Desktop.WarningOverExamBhyt';
delete from HIS_CONFIG where key='EMR.EMR_SIGN.SIGN_DISPLAY_OPTION';
delete from HIS_CONFIG where key='1: Cho phép sửa thông tin sổ thu chi và số chứng từ khi sửa thông tin giao dịch.';

