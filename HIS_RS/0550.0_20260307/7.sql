INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.ImpMestCreate.OnlyShowBidInfo', '', 
'Hiển thị các thông tin theo gói thầu ở nhập thuốc vật tư'|| CHR(13) || CHR(10) ||
'- Giá trị 1: Chỉ hiển thị Thông tin thầu (TT_THAU)'|| CHR(13) || CHR(10) ||
'- Khác 1: Hiển thị đầy đủ thông tin gói thầu (năm thầu, mã quyết định thầu, …)', '01269',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ImpMestCreate.OnlyShowBidInfo');
COMMIT;