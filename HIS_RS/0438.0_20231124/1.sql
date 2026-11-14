INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.IsEnableDeleteAggregate', '', 
'Thiết lập enable nút xóa phiếu lĩnh trả tổng hợp'|| CHR(13) || CHR(10) ||
'- 1: Chỉ enable với người tạo hoặc admin' || CHR(13) || CHR(10) ||
'- Khác 1: Enable  với tất cả tài khoản', '01076',  'HIS.Desktop.Plugins.ImpMestAggregate, HIS.Desktop.Plugins.AggrImpMestList, HIS.Desktop.Plugins.HisAggrExpMestList, HIS.Desktop.Plugins.ExpMestAggregate'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.IsEnableDeleteAggregate');
