INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.ImpMestCreate.IsWarningDifferenceLastImp', '', 
'Cấu hình cảnh báo khi nhập thuốc vật tư nếu thông tin thuốc (Số đăng ký, QC đóng gói, Tên BHYT) và thông tin vật tư (Số đăng ký) khác so với lô nhập cùng loại gần nhất.'
|| CHR(13) || CHR(10) || ' 1: Cảnh báo'
|| CHR(13) || CHR(10) || ' Khác 1: Không cảnh báo'
,
'01132',
'HIS.Desktop.Plugins.ImpMestCreate'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ImpMestCreate.IsWarningDifferenceLastImp');
COMMIT;