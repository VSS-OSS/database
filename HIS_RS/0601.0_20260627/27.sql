select * from his_config order by CONFIG_CODE desc;
INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_IMP_MEST.ALLOW_ATTACH_FILE', '',
'Cho phép đính kèm file hóa đơn/chứng từ tại màn hình Danh sách nhập'|| CHR(13) || CHR(10) ||
'- 1: có' || CHR(13) || CHR(10) ||
'- Khác 1: không', '01316', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_IMP_MEST.ALLOW_ATTACH_FILE');