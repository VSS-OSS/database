INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_SERE_SERV.BED_TEMP_SURGERY_DEPARTMENT_CODES', '',
'Các khoa được coi là Trung tâm Gây mê hồi sức: tiền giường tại các khoa này tính từ giờ kết thúc phẫu thuật; kích hoạt quy tắc hạng giường ngoại khoa theo phân loại. Trống → không áp dụng nhóm quy tắc giường ngoại khoa', '01419',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERE_SERV.BED_TEMP_SURGERY_DEPARTMENT_CODES');
COMMIT;