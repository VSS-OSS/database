INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.QD_130_BYT.SO_CHUYENTUYEN_FORMAT', '', 
' - Cấu hình khai báo SO_CHUYENTUYEN XML13 theo các key.'
|| CHR(13) || CHR(10) || ' - <#OUT_CODE;> : Số chuyển viện.'
|| CHR(13) || CHR(10) || ' - <#OUT_MONTH;> : tháng ra viện dạng mm.'
|| CHR(13) || CHR(10) || ' - <#OUT_YEAR;> : năm ra viện dạng yyyy.'
|| CHR(13) || CHR(10) || ' - <#OUT_YEAR_SHORT;> : năm ra viện dạng yy.',
'01120',
''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.QD_130_BYT.SO_CHUYENTUYEN_FORMAT');
COMMIT;
