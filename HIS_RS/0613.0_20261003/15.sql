INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.ExpMestSaleCreate.AttachPrescription.IsEnable', '0',
'Bật chức năng đính kèm đơn thuốc (chọn tệp hoặc chụp ảnh) trên phiếu xuất bán.' || CHR(13) || CHR(10) ||
'- 1: Bật. Màn Xuất bán có nút "Đính kèm đơn"; màn Danh sách xuất có cột icon đánh dấu phiếu bán đã có đơn đính kèm.' || CHR(13) || CHR(10) ||
'- 0 hoặc rỗng: Tắt (giữ nguyên giao diện như cũ).' || CHR(13) || CHR(10) ||
'Chỉ có hiệu lực khi MOS.HAS_CONNECTION_EMR = 1 (tệp lưu sang EMR, loại văn bản EXPSA).' || CHR(13) || CHR(10) ||
'Phiếu đã hoàn thành / đã thanh toán / đã xác nhận nợ: chỉ được xem và bổ sung đơn, không được xóa.',
'01438', 'HIS.Desktop.Plugins.ExpMestSaleCreate,HIS.Desktop.Plugins.HisExportMestMedicine'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ExpMestSaleCreate.AttachPrescription.IsEnable');


INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.ExpMestSaleCreate.AttachPrescription.MaxFileSizeMB', '5',
'Dung lượng tối đa (MB) của 1 tệp/ảnh đơn thuốc khi đính kèm vào phiếu xuất bán.' || CHR(13) || CHR(10) ||
'- Số dương, cho phép số thập phân (VD: 2.5). Rỗng hoặc <= 0: mặc định 5 MB.' || CHR(13) || CHR(10) ||
'- Tệp vượt dung lượng hoặc sai định dạng (chỉ nhận jpg, jpeg, png, bmp, gif, pdf) bị cảnh báo và không nhận.',
'01439', 'HIS.Desktop.Plugins.ExpMestSaleCreate,HIS.Desktop.Plugins.HisExportMestMedicine'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ExpMestSaleCreate.AttachPrescription.MaxFileSizeMB');

COMMIT;