INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.TREATMENT.USE_OUTPATIENT_IN_CODE_BY_YEAR', '', 
'1: Lần khám ngoại trú đầu tiên trong năm sẽ được cấp số vào viện mới.Các lần tái khám ngoại trú trong cùng năm sẽ sử dụng lại số vào viện đó, không tạo mới.(Nếu chọn chương trình thì sẽ dùng số vào viện theo chương trình đó)'|| CHR(13) || CHR(10) ||
'khác 1: Mỗi lần khám ngoại trú đều được cấp số vào viện mới', '01169',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.TREATMENT.USE_OUTPATIENT_IN_CODE_BY_YEAR');
COMMIT;