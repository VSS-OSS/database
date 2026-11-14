WHENEVER SQLERROR EXIT FAILURE


INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('HIS.Desktop.Plugins.Register.ByPassTextboxRoomCode', null, '1- Khi người dùng nhấn enter, sẽ bỏ qua không focus vào ô nhập mã phòng mà focus luôn vào combobox chọn phòng khám (ở phần chọn phòng khám của màn hình đăng ký tiếp đón 2)');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION) VALUES ('HIS.Desktop.Plugins.ServiceReq.PrintSplitByParent.ServiceReqTypeCode', null, 'Điền các mã loại y lệnh (liên quan đến DVKT) muốn in tách phiếu chỉ định theo nhóm cha. Các mã ngăn cách nhau bằng dấu phẩy');

UPDATE HIS_CONFIG SET VALUE = 'XN,HA' WHERE KEY = 'HIS.Desktop.Plugins.ServiceReq.PrintSplitByParent.ServiceReqTypeCode' 
AND EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignServicePrintTEST' AND VALUE = '1') AND EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignServicePrintCDHA' AND VALUE = '1');

UPDATE HIS_CONFIG SET VALUE = 'XN' WHERE KEY = 'HIS.Desktop.Plugins.ServiceReq.PrintSplitByParent.ServiceReqTypeCode'
AND EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignServicePrintTEST' AND VALUE = '1') AND NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignServicePrintCDHA' AND VALUE = '1');

UPDATE HIS_CONFIG SET VALUE = 'HA' WHERE KEY = 'HIS.Desktop.Plugins.ServiceReq.PrintSplitByParent.ServiceReqTypeCode' 
AND NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignServicePrintTEST' AND VALUE = '1') AND EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignServicePrintCDHA' AND VALUE = '1');

DELETE FROM HIS_CONFIG WHERE KEY IN ('HIS.Desktop.Plugins.AssignServicePrintTEST', 'HIS.Desktop.Plugins.AssignServicePrintCDHA');


UPDATE HIS_CONFIG SET DESCRIPTION = 'Tự động tích chọn checkbox sửa ở ô ICD hay không. 1: Tự động check. 0: Không tự động. 2: ẩn checkbox Sửa' WHERE KEY = 'HIS.Desktop.Plugins.AutoCheckIcd';

UPDATE HIS_CONFIG SET DESCRIPTION = 'Cho phép lưu nhiều hồ sơ điều trị trong ngày hay không. 1: Cho phép. 2: Chỉ cho phép với bệnh nhân cấp cứu. 3: Một bệnh nhân được phép tạo nhiều hồ sơ điều trị nếu không có 2 hồ sơ điều trị BHYT. 4: Không cho phép.' WHERE KEY = 'MOS.TREATMENT.MANY_TREATMENT_PER_DAY_OPTION';


INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.Desktop.Plugins.AssignService.IsNotAutoLoadAssignService','0','Cấu hình có hay không tự động hiển thị dữ liệu dịch vụ trên chức năng chỉ định. Đăt 1: Không hiển thị dữ liệu dịch vụ. Đặt khác 1: Có hiển thị dữ liệu dịch vụ.');