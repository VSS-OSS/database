INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.Transaction.ShowElectronicNumorder', '',
'Hiển thị thông tin số hóa đơn điện tử của hồ sơ tại chức năng viện phí. Lưu ý: Do lấy thông tin từ hệ thống hóa đơn điện tử nên chức năng sẽ tạo cảm giác chậm hơn khi bật'|| CHR(13) || CHR(10) ||
'Giá trị 1: Kiểm tra và hiển thị số hóa đơn của hồ sơ.' || CHR(13) || CHR(10) ||
'Khác 1: không hiển thị', '01223',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Transaction.ShowElectronicNumorder');
COMMIT;