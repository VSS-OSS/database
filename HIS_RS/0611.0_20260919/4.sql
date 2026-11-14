INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.HisExportMestMedicine.ViewBloodSupplySlipOption', '0',
'Cấu hình hành vi khi bấm nút cột máu trên màn Danh sách xuất của Kho Máu:'|| CHR(13) || CHR(10) ||
'- 1: Mở ngay bản xem trước Phiếu cung cấp máu và thành phần máu (mẫu in Mps000108) của đúng mã xuất trên dòng đang chọn'|| CHR(13) || CHR(10) ||
'- Khác 1 hoặc không khai báo: Giữ nguyên hành vi cũ, mở màn chi tiết bệnh án', '01413', 'HIS.Desktop.Plugins.HisExportMestMedicine'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.HisExportMestMedicine.ViewBloodSupplySlipOption');
COMMIT;