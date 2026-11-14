INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.AssignBed.Option', '1',
'Tùy chọn sử dụng chức năng chỉ định giường cho bệnh nhân:'|| CHR(13) || CHR(10) ||
'-1: Sử dụng chức năng Lịch sử giường' || CHR(13) || CHR(10) ||
'-2: Sử dụng chức năng Chỉ định giường', '01260',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignBed.Option');
COMMIT;