UPDATE HIS_CONFIG SET DESCRIPTION = 'Giá trị loại ra viện: khi kết thúc điều trị tại màn hình hồ sơ điều trị'|| CHR(13) || CHR(10) ||
'- Giá trị 1: mặc định là  ra viện.'|| CHR(13) || CHR(10) ||
'- Giá trị 2: mặc định là hẹn khám nếu bệnh nhân đúng tuyến chuyển tuyến.'|| CHR(13) || CHR(10) ||
'- Khác giá trị 1, 2: mặc định để trống.'
WHERE KEY = 'HIS.Desktop.Plugins.TreatmentFinish.SetDefaultTreatmentEndType';

UPDATE HIS_CONFIG SET DESCRIPTION = 'Giá trị loại ra viện khi kết thúc điều trị tại màn hình XỬ LÝ KHÁM, KÊ ĐƠN'|| CHR(13) || CHR(10) ||
'- Giá trị 1: mặc định là Hẹn khám.'|| CHR(13) || CHR(10) ||
'- Giá trị 2: Mặc định Cấp toa cho về.'|| CHR(13) || CHR(10) ||
'- Giá trị 3: Mặc định Hẹn khám nếu bệnh nhân có nơi đăng ký kcb ban đầu khác mã KCBBD của viện. Các trường hợp còn lại mặc định loại Cấp toa cho về.'|| CHR(13) || CHR(10) ||
'- Giá trị 4: Mặc định là  hẹn khám nếu bệnh nhân đúng tuyến chuyển tuyến hoặc bệnh nhân có nơi đăng ký kcb ban đầu khác mã KCBBD của viện. Các trường hợp còn lại mặc định loại Cấp toa cho về.'|| CHR(13) || CHR(10) ||
'- Khác giá trị 1, 2, 3, 4: mặc định để trống.'
WHERE KEY = 'HIS.Desktop.Plugins.TreatmentFinish.TreatmentEndTypeDefault';