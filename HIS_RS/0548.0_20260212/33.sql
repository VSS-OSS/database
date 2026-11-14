INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.HisAssignBlood.MediStockExternal_MinhTam', '',
'Khai báo các mã kho Minh Tâm - Khai báo theo dạng: <Mã Kho 1>|<Mã Kho 2>', '01262',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.HisAssignBlood.MediStockExternal_MinhTam');
COMMIT;