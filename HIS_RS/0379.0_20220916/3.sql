INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) VALUES  ('HIS.Desktop.Plugins.TreatmentFinish.TimeToCreateNewTreatmentInNewMonth','','',
'Khai báo thời gian tiếp đón bệnh nhân mặc định khi tích vào checkbox “Tạo hồ sơ mới” ở chức năng kết thúc điều trị. Theo định dạng HHmmss'  || CHR(13) || CHR(10) || 
'Nếu không khai báo thì mặc định lấy thời gian kết thúc điều trị.'  || CHR(13) || CHR(10) ||
'VD: tiếp đón lúc 6h00 của tháng tiếp theo 060000');

INSERT INTO HIS_CONFIG (KEY,DESCRIPTION, MODULE_LINKS) VALUES  ('HIS.Desktop.Plugins.AssignService.BedServiceType_NotAllow_For_OutPatient',
'Tùy chọn khi chỉ định dịch vụ giường đối với bệnh nhân không phải điều trị nội trú'  || CHR(13) || CHR(10) || 
'- 1: Cảnh báo chỉ định dịch vụ giường đối với bệnh nhân không phải là điều trị nội trú.'  || CHR(13) || CHR(10) ||
'- 2:  Chặn chỉ định dịch vụ giường đối với bệnh nhân không phải là điều trị nội trú.'  || CHR(13) || CHR(10) ||
'- Khác 1, 2: Cho phép lưu, không cảnh báo','HIS.Desktop.Plugins.AssignService');