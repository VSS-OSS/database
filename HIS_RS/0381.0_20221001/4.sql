INSERT INTO HIS_CONFIG (KEY,VALUE,DEFAULT_VALUE,DESCRIPTION) VALUES 
('HIS.Desktop.Plugins.TreatmentFinish.PathologicalProcessOption','','','Tùy chọn bắt buộc nhập Quá trình bệnh lý và diễn biến lâm sàng'  || CHR(13) || CHR(10) || 
'- 1: Bắt buộc nhập đối với hồ sơ điều trị ngoại trú'  || CHR(13) || CHR(10) || 
'- Khác 1: Không bắt buộc');

UPDATE HIS_CONFIG SET DESCRIPTION ='Tùy chọn bắt buộc nhập kết quả xét nghiệm, cận lâm sàng'  || CHR(13) || CHR(10) ||
'- 1: Bắt buộc nhập đối với hồ sơ điều trị nội trú hoặc điều trị ngoại trú' || CHR(13) || CHR(10) ||
'- 2: Bắt buộc nhập đối với hồ sơ điều trị nội trú, điều trị ngoại trú hoặc điều trị ban ngày' || CHR(13) || CHR(10) ||
'- Khác 1, 2: Không bắt buộc'
WHERE KEY = 'HIS.Desktop.Plugins.TreatmentFinish.SubclinicalResultOption';