UPDATE HIS_CONFIG SET DESCRIPTION = '- 1: Bắt buộc nhập Chiều cao, Cân nặng với tất cả bệnh nhân khi Lưu thông tin (bao gồm Chỉ định, Kê đơn,…).'|| CHR(13) || CHR(10) ||
'- 2: Bắt buộc nhập Chiều cao, Cân nặng với tất cả bệnh nhân khi xử trí nhập viện.'|| CHR(13) || CHR(10) ||
'- 3: Bắt buộc nhập Cân nặng, không bắt buộc nhập Chiều cao với tất cả bệnh nhân khi Lưu thông tin (bao gồm Chỉ định, Kê đơn,…).'|| CHR(13) || CHR(10) ||
'- 0 hoặc giá trị khác: Không bắt buộc.'
WHERE KEY = 'HIS.Desktop.Plugins.ExamServiceReqExecute.Dhst.RequiredWeightHeight_Option';
