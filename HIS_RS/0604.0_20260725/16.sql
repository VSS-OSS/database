INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.AssignPrescriptionYHCT.IsAutoFillHtu', '0',
'Bật/tắt tự động lấy "Cách dùng" từ danh mục Loại thuốc điền vào đơn khi kê YHCT'|| CHR(13) || CHR(10) ||
'0 mặc định; BV Trần Lãm đặt 1 để bật', '01330',  'HIS.Desktop.Plugins.AssignPrescriptionYHCT'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescriptionYHCT.IsAutoFillHtu');
COMMIT;