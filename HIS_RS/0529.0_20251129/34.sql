INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'His.Desktop.AssignService.HisPackage.ServicePatyForServicePackage', '',
'Cấu hình chính sách giá áp dụng cho các dịch vụ trong gói'|| CHR(13) || CHR(10) ||
'1- Áp dụng cả các chính sách giá không tương ứng với gói' || CHR(13) || CHR(10) ||
'Khác 1- Chỉ áp dụng các chính sách giá tương ứng với gói', '01221',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'His.Desktop.AssignService.HisPackage.ServicePatyForServicePackage');
COMMIT;

