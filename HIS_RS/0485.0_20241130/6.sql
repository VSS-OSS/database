INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.AssignPrescription.IsRequiredHtu', '', 
'Cấu hình bắt buộc nhập Cách dùng khi kê đơn phòng khám, dự trù thuốc điều trị, xuất thuốc tủ trực'|| CHR(13) || CHR(10) ||
'- 1: Bắt buộc' || CHR(13) || CHR(10) ||
'- Khác 1: Không bắt buộc', '01142',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescription.IsRequiredHtu');