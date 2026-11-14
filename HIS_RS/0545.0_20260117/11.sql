INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.QD_130_BYT.XML3.MA_BAC_SI_EXAM_OPTION', '',
'Cấu hình người khám lấy lên XML3 MA_BAC_SI'|| CHR(13) || CHR(10) ||
'1: Tất cả người chỉ định y lệnh con của y lệnh khám' || CHR(13) || CHR(10) ||
'2: Tất cả người chỉ định y lệnh con của y lệnh khám và người thực hiện y lệnh khám' || CHR(13) || CHR(10) ||
'Khác 1, 2: Người thực hiện y lệnh khám', '01247',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.QD_130_BYT.XML3.MA_BAC_SI_EXAM_OPTION');
COMMIT;