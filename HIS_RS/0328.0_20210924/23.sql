UPDATE his_config SET description = 'Tùy chọn hiển thị "Số ngày sử dụng thuốc" trên tờ điều trị (chỉ áp dụng đối với biểu mẫu .repx). Cụ thể:'|| CHR(13) || CHR(10) ||

'- 1: Hiển thị số ngày sử dụng thuốc theo nhóm thuốc'|| CHR(13) || CHR(10) ||
'- 2: Theo loại thuốc'|| CHR(13) || CHR(10) ||
'- 3: Theo hoạt chất và đường dùng (2 thuốc khác nhau nhưng có hoạt chất và đường dùng giống nhau thì vẫn được đánh số ngày sử dụng thuốc)'|| CHR(13) || CHR(10) ||
'- 4: Nếu loại thuốc được check ""Đếm số ngày dùng"" thì hiển thị đếm số ngày sử dụng theo loại thuốc, nếu không sẽ hiển thị theo nhóm thuốc.'|| CHR(13) || CHR(10) ||
'- 5: Nếu loại thuốc được check "Đếm số ngày dùng" thì hiển thị đếm số ngày sử dụng theo loại thuốc trong ngày'
WHERE Key = 'HIS.Desktop.Plugins.TrackingPrint.UsedDayCountingOption';