UPDATE HIS_CONFIG
SET DESCRIPTION =
'Cấu hình chính sách giá áp dụng cho các dịch vụ trong gói:' || CHR(13) || CHR(10) ||
'1- Áp dụng các chính sách giá ngoài gói' || CHR(13) || CHR(10) ||
'2- Áp dụng các chính sách giá trong gói, nếu không có sẽ áp dụng các chính sách giá ngoài gói' || CHR(13) || CHR(10) ||
'3- Áp dụng các chính sách giá trong gói, nếu không có sẽ áp dụng các chính sách giá ngoài gói, tự động chọn đối tượng phụ thu nếu đối tượng bệnh nhân bắt buộc phụ thu' || CHR(13) || CHR(10) ||
'Khác 1, 2, 3- Chỉ áp dụng một chính sách giá trong gói tương ứng với đối tượng bệnh nhân'
WHERE KEY = 'His.Desktop.AssignService.HisPackage.ServicePatyForServicePackage';

COMMIT;