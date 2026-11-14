INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'His.Desktop.AssignService.HisPackage.UsageCheckInterval', '',
'Mô tả: Cấu hình khai báo thời gian định kỳ kiểm tra số lượng sử dụng gói trên 1 ngày. Thời gian tính bằng giây.'
, '01219',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'His.Desktop.AssignService.HisPackage.UsageCheckInterval');
COMMIT;

