INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.Register.HideAddressLevel', '1',
'Hiển thị cấu trúc Tỉnh/Huyện/Xã: 1-Ẩn, Khác 1-Hiện'|| CHR(13) || CHR(10) ||
'1-Ẩn' || CHR(13) || CHR(10) ||
'Khác 1-Hiện', '01231',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Register.HideAddressLevel');
commit;