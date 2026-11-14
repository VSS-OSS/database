INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.ConnectionTest.IsRequiredSampled', '0', 
'Bắt buộc phải lấy mẫu bệnh phẩm mới hiển thị ở màn hình kết nối xét nghiệm:'|| CHR(13) || CHR(10) ||
'- 1- Bắt buộc.' || CHR(13) || CHR(10) ||
'- Khác 1- Không bắt buộc.', '01039',  'HIS.Desktop.Plugins.ConnectionTest'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ConnectionTest.IsRequiredSampled');
