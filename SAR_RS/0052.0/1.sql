-- TK-589 (BV Phu San Me Kong): Don dat hang nha cung cap co gui mail
-- Khai 2 mau in cua nhom chuc nang Cung ung hang hoa vao SAR_PRINT_TYPE.
-- Hai mau da co tep mau va bo xu ly trong repo nhung chua tung duoc khai,
-- thieu dong nay thi bam In bao "Khong ton tai ma in".
-- Chay lai nhieu lan duoc.

INSERT INTO SAR_PRINT_TYPE (PRINT_TYPE_CODE, PRINT_TYPE_NAME, FILE_PATTERN, IS_ACTIVE)
SELECT 'Mps000528', 'Đơn đặt hàng', 'Mps000528_DonDatHang__', 1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM SAR_PRINT_TYPE WHERE UPPER(PRINT_TYPE_CODE) = 'MPS000528');

INSERT INTO SAR_PRINT_TYPE (PRINT_TYPE_CODE, PRINT_TYPE_NAME, FILE_PATTERN, IS_ACTIVE)
SELECT 'Mps000529', 'Phiếu dự trù cung ứng', 'Mps000529_PhieuDuTruCungUng__', 1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM SAR_PRINT_TYPE WHERE UPPER(PRINT_TYPE_CODE) = 'MPS000529');

COMMIT;
