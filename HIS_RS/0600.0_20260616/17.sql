INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_EXP_MEST.DONOT_ALLOW_UNEXPORT_SALE_WHEN_HAS_TRANSACTION', '0',
'Chặn hủy thực xuất phiếu xuất bán khi còn giao dịch thanh toán chưa hủy:' || CHR(13) || CHR(10) ||
'1: Chặn hủy thực xuất phiếu xuất bán khi còn giao dịch thanh toán chưa hủy' || CHR(13) || CHR(10) ||
'Khác 1: Giữ nguyên hành vi hiện tại', '01313', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_EXP_MEST.DONOT_ALLOW_UNEXPORT_SALE_WHEN_HAS_TRANSACTION');
COMMIT;
