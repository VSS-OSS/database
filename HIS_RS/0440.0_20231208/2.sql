UPDATE HIS_CONFIG SET DESCRIPTION = '- 1: Cảnh báo khi Kết thúc khám, Kết thúc điều trị trong trường hợp tồn tại y lệnh khám mà y lệnh này chưa được chỉ định dịch vụ'|| CHR(13) || CHR(10) ||
'- 2:  Chặn khi Kết thúc khám, Kết thúc điều trị trong trường hợp tồn tại y lệnh khám mà y lệnh này chưa được chỉ định dịch vụ'|| CHR(13) || CHR(10) ||
'- Khác 1, 2: Không cảnh báo'
WHERE KEY = 'HIS.Desktop.Plugins.TreatmentFinish.MustChooseSeviceExam.Option';