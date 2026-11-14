INSERT INTO SDA_CONFIG_APP (KEY, DESCRIPTION, APP_CODE, MODULE_LINKS) 
SELECT 'CONFIG_KEY_HIS_DESKTOP_ASSIGN_SERVICE_IS_NOT_AUTO_CHOOSING_WHEN_SEARCH', 
'- 1: Khi chỉ định dịch vụ kỹ thuật, không tự động tích chọn dịch vụ nếu tìm kiếm chỉ ra 1 kết quả.'|| CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- Khác 1: Khi chỉ định dịch vụ kỹ thuật, tự động chọn dịch vụ nếu tìm kiếm chỉ ra 1 kết quả',
'HIS',
'HIS.Desktop.Plugins.AssignService'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM SDA_CONFIG_APP WHERE KEY = 'CONFIG_KEY_HIS_DESKTOP_ASSIGN_SERVICE_IS_NOT_AUTO_CHOOSING_WHEN_SEARCH');