update his_config set key = 'HIS.Desktop.Plugins.ImpMestCreate.AutoRoundExpPriceOption',
description =  
'1. Tự động làm tròn giá bán ở màn hình nhập thuốc/vật tư theo quy tắc: Phần thập phân lớn hơn hoặc bằng 0.5 thì làm tròn lên, bé hơn 0.5 thì làm tròn xuống'|| CHR(13) || CHR(10) || 
'2.Làm tròn xuống'|| CHR(13) || CHR(10) ||
'3.Làm tròn lên'
where key = 'HIS.Desktop.Plugins.ImpMestCreate.IsAutoRoundExpPrice';

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) 
VALUES ('HIS.Desktop.Plugins.ImpMestCreate.AmountDecimalNumber','',
'Cấu hình số chữ số sau phần thập phân làm tròn khi thiết lập giá bán ở màn hình nhập thuốc vật tư' ,
'HIS.Desktop.Plugins.ImpMestCreate');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) 
VALUES ('HIS.Desktop.Plugins.TransDepartment.WarningOptionInCaseOfUnassignTrackingServiceReq','',
'Tùy chọn cảnh báo khi y lệnh chưa gán tờ điều trị khi chuyển khoa và kết thúc điều trị'|| CHR(13) || CHR(10) ||
'0: Không kiểm tra' || CHR(13) || CHR(10) ||
'1.Chặn không cho thực hiện' || CHR(13) || CHR(10) ||
'2.Cảnh báo và vẫn cho thực hiện',
'HIS.Desktop.Plugins.TransDepartment');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) 
VALUES ('MOS.HIS_TREATMENT.AUTO_SET_ICD_WHEN_FINISH_IN_ADDITION_EXAM','',
'Cấu hình tự động điền thông tin bệnh khi kết thúc điều trị tại phòng khám thêm.'|| CHR(13) || CHR(10) ||
'- 1: Tự động điền icd theo quy tắc: Bệnh chính là bệnh chính của y lệnh là khám chính. Bệnh phụ là tất cả bệnh chính, bệnh phụ của tất cả các y lệnh đã chỉ định cho hồ sơ.' || CHR(13) || CHR(10) ||
'- Khác 1: Icd lấy theo thông tin người dùng nhập.',
'HIS.Desktop.Plugins.ExamServiceReqExecute');

commit;
