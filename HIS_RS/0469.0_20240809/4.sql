INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.HisImportKsk.National_Required', '', 
' - Cấu hình hệ thống bắt buộc nhập thông tin mã quốc gia khi nhập khẩu khám sức khỏe'
|| CHR(13) || CHR(10) || ' - Giá trị 1: Bắt buộc.'
|| CHR(13) || CHR(10) || ' - Giá trị khác 1: Không bắt buộc.',
'01119',
''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.HisImportKsk.National_Required');
COMMIT;