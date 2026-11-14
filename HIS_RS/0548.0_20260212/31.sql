INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.Library.Bordereau.Mps.IsGroupHeinServiceByUseTime', '', 
'Nhóm thuốc/vật tư BHYT theo ngày dự trù khi in bảng kê'|| CHR(13) || CHR(10) ||
'- 1: Áp dụng' || CHR(13) || CHR(10) ||
'- Khác 1: Không áp dụng', '01261',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Library.Bordereau.Mps.IsGroupHeinServiceByUseTime');
COMMIT;