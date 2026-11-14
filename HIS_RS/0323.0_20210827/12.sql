INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,module_links) VALUES ('HIS.Desktop.Plugins.Test.CheckValueMaxlengthOption','1','Tùy chọn chặn trường "giá trị" khi nhập quá 50 ký tự: '  || CHR(13) || CHR(10) ||
'- 0: Không chặn / không cảnh báo'  || CHR(13) || CHR(10) ||
'- 1: Chặn'  || CHR(13) || CHR(10) ||
'- 2: Cảnh báo','HIS.Desktop.Plugins.ConnectionTest');

COMMIT;