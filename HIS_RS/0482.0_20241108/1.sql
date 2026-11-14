INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.RegisterExamKiosk.HomeButton', '', 
'Cấu hình thông tin các nút hiển thị trên màn hình home. Giá trị điền theo định dạng json như sau:'
|| CHR(13) || CHR(10) || '['
|| CHR(13) || CHR(10) || '{"ButtonName":"Sơ đồ bệnh viện","ButtonLink":"http://123.456.78.9:123/?abc"},'
|| CHR(13) || CHR(10) || '{"ButtonName":"Bảng giá dịch vụ","ButtonLink":"http://123.456.78.9:123/?xyz"},'
|| CHR(13) || CHR(10) || '...'
|| CHR(13) || CHR(10) || ']'
,
'01136',
'HIS.Desktop.Plugins.RegisterExamKiosk'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.RegisterExamKiosk.HomeButton');
COMMIT;