update his_config
set description = 
'Cấu hình chính sách giá áp dụng cho các dịch vụ trong gói:'|| CHR(13) || CHR(10) ||
'1- Áp dụng các chính sách giá ngoài gói' || CHR(13) || CHR(10) ||
'2- Áp dụng các chính sách giá trong gói, nếu không có sẽ áp dụng các chính sách giá ngoài gói' || CHR(13) || CHR(10) ||
'Khác 1, 2- Chỉ áp dụng một chính sách giá trong gói tương ứng với đối tượng bệnh nhân'
where key = 'His.Desktop.AssignService.HisPackage.ServicePatyForServicePackage';
commit;