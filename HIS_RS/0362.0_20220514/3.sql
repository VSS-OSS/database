INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.CallPatient.OptionCall', null, 'Tùy chọn khi mở màn hình chờ:'|| CHR(13) || CHR(10) ||
'- 1: Khi mở màn hình chờ sẽ gọi gián tiếp qua exe độc lập(exe này giữ xử lý giống dll module của HIS)' || CHR(13) || CHR(10) ||
'- Khác: Khi mở màn hình chờ sẽ gọi trực tiếp dll module của HIS'
, '');