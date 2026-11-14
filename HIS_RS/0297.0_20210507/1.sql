INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.SurgServiceReqExecute.RequiredGroupPTTTOption','1','Bắt buộc nhập " phân loại" ở màn hình phẫu thuật thủ thuật'|| CHR(13) || CHR(10) ||
'1: Luôn bắt buộc nhập "Phân loại"' || CHR(13) || CHR(10) ||
'Khác 1: Chỉ bắt buộc nhập "Phân loại" với dịch vụ được khai báo nhóm PTTT','HIS.Desktop.Plugins.SurgServiceReqExecute.RequiredGroupPTTTOption');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.Register.IsNotAutoFocusOnExistsPatient','0','Cấu hình tự động focus con trỏ vào bản ghi bệnh nhân đầu tiên trên popup chọn bệnh nhân ở màn hình Tiếp đón'|| CHR(13) || CHR(10) ||
'1: Không tự động focus'|| CHR(13) || CHR(10) ||
'Khác 1: Tự động focus vào bản ghi đầu tiên','HIS.Desktop.Plugins.RegisterV2');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('MOS.EPAYMENT.IS_USING_EXECUTE_ROOM_PAYMENT','0','Cấu hình có bật tính năng thanh toán điện tử tại phòng khám/CLS hay không'|| CHR(13) || CHR(10) ||
'1: Bật'|| CHR(13) || CHR(10) ||
'Khác 1: Không bật','HIS.Desktop.Plugins.RegisterV2,HIS.Desktop.Plugins.AssignService');


commit;
