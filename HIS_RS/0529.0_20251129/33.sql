INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.SurgServiceReqExecute.RequirePrepCleaningAndGrouping', '', 
'Bắt buộc nhập thời gian chuẩn bị và thời gian vệ sinh phòng mổ (màn xử lý PTTT) và phân nhóm mổ (màn tạo biên bản hội chẩn)'|| CHR(13) || CHR(10) ||
'- 1: Bắt buộc' || CHR(13) || CHR(10) ||
'- Khác 1: không bắt buộc', '01220',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.SurgServiceReqExecute.RequirePrepCleaningAndGrouping');
COMMIT;