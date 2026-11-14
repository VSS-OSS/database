INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.ExpMestAggregate.IsAggregateByDepartment', '', 
'Tùy chọn hiển thị kho xuất theo khoa'|| CHR(13) || CHR(10) ||
'- 1: Hiển thị kho xuất theo khoa' || CHR(13) || CHR(10) ||
'- Khác 1: Không hiên thị kho xuất theo khoa', '01265',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ExpMestAggregate.IsAggregateByDepartment');
COMMIT;