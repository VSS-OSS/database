INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.HisTreatment.EnableIsLockAfterFinishIfHasNoPatientPrice', '', 
'Hiển thị nút "Khóa viện phí" ở chức năng bảng kê hay không'|| CHR(13) || CHR(10) ||
'1- Có' || CHR(13) || CHR(10) ||
'Khác 1- không', '01212',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.HisTreatment.EnableIsLockAfterFinishIfHasNoPatientPrice');
COMMIT;