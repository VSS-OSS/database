INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.MedicineSaleBill.ReceiptPrintTypeCode',
       '',
       '',
       'Mã mẫu in biên nhận thanh toán ở màn hình "Xuất hóa đơn bán thuốc" (nhà thuốc), dùng khi tích "In biên lai" và ở menu In -> "In biên lai".' || CHR(13) || CHR(10) ||
       '- Mps000527: In biên nhận bằng mẫu "Biên nhận thanh toán (nhà thuốc)". Tích "In biên lai" thì Lưu ký, Lưu, Lưu In đều in thẳng biên nhận ra máy in đã chọn cho Mps000527, không hỏi chọn mẫu, không xem trước, không in thêm phiếu xuất bán Mps000092. Hình thức thanh toán QR không tự in. Menu In -> "In biên lai" in lại bằng Mps000527 theo chế độ in chung.' || CHR(13) || CHR(10) ||
       '- Để trống: Như hiện tại - in biên lai bằng Mps000092 (hỏi chọn tệp mẫu).',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.MedicineSaleBill',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.MedicineSaleBill.ReceiptPrintTypeCode');
COMMIT;
