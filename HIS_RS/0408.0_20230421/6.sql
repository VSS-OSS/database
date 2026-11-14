INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.RegisterExamKiosk.DoNotAllowToEditDefaultRouteType', '', 
'- 1: Không cho phép sửa Loại tuyến mặc định khi tiếp đón kiot.'|| CHR(13) || CHR(10) ||
'- Khác 1: Cho phép', '01046',  'HIS.Desktop.Plugins.RegisterExamKiosk'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.RegisterExamKiosk.DoNotAllowToEditDefaultRouteType');
