INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.ImpMestCreate.NotAutoIsNotSell', '',
'Mô tả: Không tự động tích “không bán” khi nhập thuốc vật tư nếu không tích giá bán bằng giá nhập'|| CHR(13) || CHR(10) ||
'1: Không tự động tích' || CHR(13) || CHR(10) ||
'Khác 1: Tự động tích', '01228',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ImpMestCreate.NotAutoIsNotSell');
COMMIT;