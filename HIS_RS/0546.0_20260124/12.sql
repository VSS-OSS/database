INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.RegisterV2.RequestSkinCare', '',
'1: Hiển thị checkBox "Nhận chỉ dẫn hỗ trợ điều trị bằng các sản phẩm chăm sóc da" ở màn hình Tiếp đón'|| CHR(13) || CHR(10) ||
'2: Hiển thị checkBox "Nhận chỉ dẫn hỗ trợ điều trị bằng các sản phẩm chăm sóc da" ở màn hình Tiếp đón và mặc định là Checked' || CHR(13) || CHR(10) ||
'Khác: Không hiển thị', '01249',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.RegisterV2.RequestSkinCare');
COMMIT;