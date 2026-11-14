UPDATE HIS_CONFIG
  SET DESCRIPTION = 'Giá trị loại ra viện khi kết thúc điều trị tại màn hình XỬ LÝ KHÁM, KÊ ĐƠN'|| CHR(13) || CHR(10) ||
  '- Giá trị 0 hoặc không khai báo: mặc định để trống.'|| CHR(13) || CHR(10) ||
  '- Giá trị 1: mặc định là hẹn khám.'|| CHR(13) || CHR(10) ||
  '- Giá trị 2: Mặc định cấp toa cho về.'|| CHR(13) || CHR(10) ||
  '- Giá trị 3: Mặc định Hẹn khám nếu bệnh nhân có nơi đăng ký kcb ban đầu khác mã KCBBD của viện. Các trường hợp còn lại mặc định loại Cấp toa cho về.'
   Where KEY ='HIS.Desktop.Plugins.TreatmentFinish.TreatmentEndTypeDefault';