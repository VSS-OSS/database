UPDATE HIS_CONFIG SET DESCRIPTION = 
'Tùy chọn kiểm tra tương tác thuốc:'|| CHR(13) || CHR(10) ||
'- Giá trị 1: kiểm tra tương tác thuốc đang chọn với thuốc trong đơn đang kê và thuốc cùng đợt điều trị có cùng ngày kê đơn' || CHR(13) || CHR(10) ||
'- Giá trị 2: kiểm tra tương tác thuốc đang chọn với thuốc trong đơn đang kê và thuốc cùng đợt điều trị có cùng ngày kê đơn và thuốc khác đợt điều trị vẫn sử dụng vào ngày kê đơn' || CHR(13) || CHR(10) ||
'- Giá trị 3: kiểm tra tương tác thuốc đang chọn với thuốc trong đơn đang kê và thuốc cùng đợt điều trị có cùng ngày kê đơn và thuốc khác đợt điều trị vẫn sử dụng vào ngày kê đơn, nếu cùng cách dùng khai báo Kiểm tra tương tác thuốc'
WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescription.AcinInteractiveOption';