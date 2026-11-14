INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.HIS_SERE_SERV.DO_NOT_ALLOW_TO_UPDATE_WHEN_EXP_MEST_FINISH', '', 
'Cấu hình cho phép sửa bảng kê thanh toán với thuốc/vật tư:'|| CHR(13) || CHR(10) ||
'- 1: Chỉ cho phép sửa khi phiếu xuất chưa thực xuất' || CHR(13) || CHR(10) ||
'- Khác 1: Luôn cho phép sửa', '01058',  'HIS.Desktop.Plugins.Bordereau, HIS.Desktop.Plugins.CallPatientTypeAlter'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERE_SERV.DO_NOT_ALLOW_TO_UPDATE_WHEN_EXP_MEST_FINISH');
