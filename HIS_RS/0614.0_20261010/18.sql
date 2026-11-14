INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.ExpMestSaleCreate.IsShowPendingPatientList', '',
'Màn Xuất bán: chọn bệnh nhân có đơn chưa tạo phiếu xuất trong ngày trực tiếp tại ô Bệnh nhân (danh sách thả xuống, khi không tích Vãng lai), lưu xong tự nạp lại danh sách.' || CHR(13) || CHR(10) ||
'Khác 1 = giữ như hiện tại', '01458', 'HIS.Desktop.Plugins.ExpMestSaleCreate'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ExpMestSaleCreate.IsShowPendingPatientList');
COMMIT;