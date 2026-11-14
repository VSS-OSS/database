INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.ContentSubclinical.ShowResultWhenReqComplete', '', 
'- 1: Chỉ xem kết quả CLS khi y lệnh hoàn thành'|| CHR(13) || CHR(10) ||
'- Khác: Luôn xem được kết quả', '01072',  'HIS.Desktop.Plugins.ContentSubclinical, HIS.Desktop.Plugins.BedRoomPartial, HIS.Desktop.Plugins.ServiceReqList, HIS.Desktop.Plugins.ExecuteRoom'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ContentSubclinical.ShowResultWhenReqComplete');
