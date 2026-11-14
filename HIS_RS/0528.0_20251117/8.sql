INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.AllowMps49GroupAllDrugs', '',
'Mô tả: cho phép in gộp tất cả các thuốc vào mps000049'|| CHR(13) || CHR(10) ||
'1: cho phép' || CHR(13) || CHR(10) ||
'khác 1: không cho phép', '01208',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AllowMps49GroupAllDrugs');
COMMIT;