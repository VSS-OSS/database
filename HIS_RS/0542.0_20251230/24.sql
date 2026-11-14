INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.EnterKskInfomantion.HiddenTabOption', '1', 
'Tùy chọn ẩn tab khám sức khoẻ'|| CHR(13) || CHR(10) ||
'- 1: Hiển thị tab Khám chung, ẩn tab Khám sức khoẻ định kỳ' || CHR(13) || CHR(10) ||
'- 2: Ẩn tab Khám chung, hiển thị tab Khám sức khoẻ định kỳ', '01240',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.EnterKskInfomantion.HiddenTabOption');

commit;