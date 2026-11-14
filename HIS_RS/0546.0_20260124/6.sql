INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.HisMachine_ShowOption', '1',
'Cấu hình tuỳ chọn máy cls:'|| CHR(13) || CHR(10) ||
'1- chọn theo dịch vụ - máy' || CHR(13) || CHR(10) ||
'2- chọn theo phòng xử lý - máy', '01248', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.HisMachine_ShowOption');
COMMIT;