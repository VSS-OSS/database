INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.Transaction.IsRequiredLatchApproveStore', '', 
'Bắt buộc duyệt hồ sơ bệnh án đối với hồ sơ đã kết thúc điều trị mới hiển thị ở màn hình thu ngân hay không' 
|| CHR(13) || CHR(10) || ' 1 - Bắt buộc.' || CHR(13) || CHR(10) || 'Khác 1 - không bắt buộc', '01106',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Transaction.IsRequiredLatchApproveStore');