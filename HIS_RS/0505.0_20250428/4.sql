INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.AssignPrescription.EgfrOption', '', 
'Cấu hình khai báo phương pháp đo Creatinin máu dùng để tính Mức lọc cầu thận ước tính (eGFR)'|| CHR(13) || CHR(10) ||
'- 1: Phương pháp Jaffe' || CHR(13) || CHR(10) ||
'- Khác 1: Phương pháp IDMS', '01160',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescription.EgfrOption');
COMMIT;