INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.QD_130_BYT.XML4.LAY_DVU_PTTT', '',
'Lấy dịch vụ PTTT lên XML4 của XML130'|| CHR(13) || CHR(10) ||
'1: Chỉ lấy dịch vụ PTTT không gắn với tờ điều trị' || CHR(13) || CHR(10) ||
'2: Lấy dịch vụ PTTT có gắn tờ điều trị và không gắn tờ điều trị '|| CHR(13) || CHR(10) || 
'Khác 1, 2: Không lấy dịch vụ PTTT', '01230',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.QD_130_BYT.XML4.LAY_DVU_PTTT');
COMMIT;