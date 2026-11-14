INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.ExamServiceReqExecute.Dhst.RequiredWeightHeight_Option', '', 
'- 1: Bắt buộc nhập Chiều cao, Cân nặng với tất cả bệnh nhân khi Lưu thông tin (bao gồm Chỉ định, Kê đơn,…)'|| CHR(13) || CHR(10) ||
'- 2: Bắt buộc nhập Chiều cao, Cân nặng với tất cả bệnh nhân khi xử trí nhập viện' || CHR(13) || CHR(10) ||
'- 0 hoặc giá trị khác: Không bắt buộc', '01049',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ExamServiceReqExecute.Dhst.RequiredWeightHeight_Option');
