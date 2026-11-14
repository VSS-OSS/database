INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
    'HIS.Desktop.Plugins.MedicineSaleBill.PrintMps000092AfterSaveSign',
    '0',
    'Xuất hóa đơn bán thuốc: sau khi Lưu ký phát hành hóa đơn điện tử thành công thì mở luôn hộp Chọn mẫu in Phiếu xuất bán (Mps000092) để chọn mẫu Biên nhận thanh toán và in. Giá trị 1: Bật; giá trị khác 1 hoặc không có key: Tắt, giữ nguyên hành vi hiện tại.',
    '01472',
    ''
FROM DUAL
WHERE NOT EXISTS
(
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'HIS.Desktop.Plugins.MedicineSaleBill.PrintMps000092AfterSaveSign'
);