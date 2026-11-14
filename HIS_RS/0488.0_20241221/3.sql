INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.HisExportMestMedicine.AllowToEditFinishTimeOutPres', '', 
'Cấu hình cho phép điền Thời gian xuất của Đơn phòng khám khi thực xuất thuốc vật tư tại Danh sách xuất'|| CHR(13) || CHR(10) ||
'- 1: Cho phép' || CHR(13) || CHR(10) ||
'- Khác 1: Không cho phép', '01144',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.HisExportMestMedicine.AllowToEditFinishTimeOutPres');
COMMIT;