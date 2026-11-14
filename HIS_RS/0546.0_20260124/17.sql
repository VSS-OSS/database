INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.HIS_EXP_MEST.AGGR_EXAM_BY_TREATMENT_OPTION', '1', 
'Tùy chọn cách tổng hợp đơn và cấp STT'|| CHR(13) || CHR(10) ||
'- 1: Tổng hợp và sinh số thứ tự theo hồ sơ và kho' || CHR(13) || CHR(10) ||
'- 2: Tổng hợp đơn theo hồ sơ, mỗi kho tổng hợp thành 1 đơn, số thứ tự tăng theo khu vực (cần thiết lập khu vực cho kho, nếu không thiết lập thì các kho này đều chung dải số thứ tự)', '01250',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_EXP_MEST.AGGR_EXAM_BY_TREATMENT_OPTION');