INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.PublicMedicine.OnlyApprovedExpMest',
       '0',
       '0',
       'Phiếu công khai thuốc chỉ in thuốc, vật tư có phiếu lĩnh đã được kho duyệt. Áp dụng cho 4 màn: "Công khai thuốc" (Mps000177, Mps000486), "Công khai thuốc theo ngày" (Mps000116), "Công khai thuốc theo giai đoạn" (Mps000088), "Công khai thuốc nhiều bệnh nhân" (Mps000522).' || CHR(13) || CHR(10) ||
       '- 1: Chỉ in thuốc, vật tư thuộc phiếu xuất ở trạng thái "Đang thực hiện" (kho đã duyệt) hoặc "Hoàn thành" (đã thực xuất), số lượng theo số kho duyệt. Không in thuốc tự mua, thuốc ngoài kho.' || CHR(13) || CHR(10) ||
       '- 0 hoặc để trống: Như hiện tại - in cả thuốc chưa được kho duyệt và thuốc ngoài kho.',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.PublicMedicineGeneral,HIS.Desktop.Plugins.PublicMedicineByDate,HIS.Desktop.Plugins.PublicMedicineByPhased,HIS.Desktop.Plugins.PublicMedicineMultiPatient',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.PublicMedicine.OnlyApprovedExpMest');
COMMIT;
