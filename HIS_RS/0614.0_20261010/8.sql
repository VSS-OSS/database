INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.AssignPrescription.IsSplitMedicineByHtu',
       '',
       '',
       'Tách thuốc thành nhiều dòng khi cách dùng khác nhau.'
        || CHR(13) || CHR(10) || '1: Khi lưu đơn, các dòng cùng một thuốc nhưng khác cách dùng được giữ thành các dòng riêng, không gộp và không cộng dồn số lượng.'
        || CHR(13) || CHR(10) || 'Khác 1 hoặc để trống: Xử lý như cũ. Các dòng cùng thuốc vẫn được gộp lại dù khác cách dùng, chỉ tách riêng khi liều dùng khác nhau.',
       LPAD(TO_CHAR(MAX(TO_NUMBER(TRIM(CONFIG_CODE))) + 1), 5, '0'),
       'HIS.Desktop.Plugins.AssignPrescriptionPK',
       1
FROM HIS_CONFIG
WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')
  AND NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescription.IsSplitMedicineByHtu');
COMMIT;