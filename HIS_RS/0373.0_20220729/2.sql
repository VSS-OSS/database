INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) VALUES 
('HIS.Desktop.Plugins.TreatmentFinish.SubclinicalResultOption','','','Tùy chọn bắt buộc nhập kết quả xét nghiệm, cận lâm sàng'  || CHR(13) || CHR(10) || 
'- 1: Bắt buộc nhập đối với hồ sơ điều trị nội trú hoặc điều trị ngoại trú'  || CHR(13) || CHR(10) || 
'- Khác 1: Không bắt buộc');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES 
('HIS.Desktop.Plugins.ExecuteServiceReq.SignWarningOption','','Cấu hình cảnh báo y lệnh chưa có văn bản ký khi xử lý dịch vụ'  || CHR(13) || CHR(10) || 
'- 1: Chặn nếu y lệnh chưa có văn bản đã ký'  || CHR(13) || CHR(10) || 
'- 2: Cảnh báo nếu y lệnh chưa có văn bản đã ký' || CHR(13) || CHR(10) || 
'- Khác 1,2: Không cảnh báo');