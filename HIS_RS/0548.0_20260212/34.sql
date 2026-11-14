INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.HisAssignBlood.MediStockExternal_MinhTam.BaseUrl', '',
'Địa chỉ API Kho máu Minh Tâm', '01263',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.HisAssignBlood.MediStockExternal_MinhTam.BaseUrl');
COMMIT;