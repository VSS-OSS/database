INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) 
VALUES ('MOS.HIS_DEPARTMENT_TRAN.DEPARTMENT_IN_TIME_NOT_GREATER_THAN_CURRENT_TIME','',
'1: Không cho phép tiếp nhận bệnh nhân lớn hơn thời gian hiện tại. Khác 1: Cho phép ' ,
'HIS.Desktop.Plugins.TransDepartment');

update his_config set description = 
'- 0: Không hiển thị mặc định phòng xử lý'|| CHR(13) || CHR(10) || 
'- 1: Hiển thị phòng xử lý mặc định ở màn hình chỉ định dịch vụ (nếu có nhiều hơn 1 phòng thì hiển thị ưu tiên theo: cùng phòng làm việc --> cùng khoa --> cùng chi nhánh).'|| CHR(13) || CHR(10) ||
'- 2: Không hiển thị mặc định phòng xử lý và không cho phép người dùng chọn.'
where key = 'HIS.Desktop.Plugins.AssignService.ShowDefaultExecuteRoom';

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) 
VALUES ('HIS.Desktop.Plugins.InfusionCreate.AllowEditingMixedInfusionInfusion','',
'- 1. Cho phép sửa thông tin phiếu pha truyền nếu có thông tin thuốc pha truyền cùng nhau.' || CHR(13) || CHR(10) ||
'- Khác 1. Không cho phép' ,
'HIS.Desktop.Plugins.InfusionCreate');

commit;