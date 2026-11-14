INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_SERE_SERV.BED_TEMP_PLUS_ONE_DAY_MEDI_ORG_CODES', '',
'Danh sách 13 bệnh viện trực thuộc BYT theo BB 2885 mục 3: hồ sơ kết thúc bằng Chuyển viện đến một trong các CSKCB này được cộng 1 ngày giường. Trống → không cộng theo điều kiện này', '01420',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERE_SERV.BED_TEMP_PLUS_ONE_DAY_MEDI_ORG_CODES');
COMMIT;