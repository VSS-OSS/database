UPDATE HIS_CONFIG
  SET DESCRIPTION = 'Tùy chọn kiểm tra tương tác thuốc:'|| CHR(13) || CHR(10) ||
'- 1: Kiểm tra tương tác thuốc trong cùng 1 ngày chỉ định.'|| CHR(13) || CHR(10) ||
'- 2: Kiểm tra tương tác thuốc giữa các đợt điều trị với nhau khi chưa sử dụng hết thuốc'|| CHR(13) || CHR(10) ||
'- Khác 1, 2: Chỉ kiểm tra tương tác thuốc trong cùng 1 đơn.'
  WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescription.AcinInteractiveOption';