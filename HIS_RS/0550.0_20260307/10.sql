INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_TREATMENT.FINISH.CHECK_USED_DRUG_QUANTITY_MISMATCH', '',
'Mô tả: kiểm tra Tổng số lượng thuốc bệnh nhân đã dùng khác tổng số lượng thuốc đã kê khi kết thúc điều trị'|| CHR(13) || CHR(10) ||
' - 1: Chặn'|| CHR(13) || CHR(10) ||
' - 2: Cảnh báo' || CHR(13) || CHR(10) ||
' - Khác 1, 2 không xử lý gì', '01271',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TREATMENT.FINISH.CHECK_USED_DRUG_QUANTITY_MISMATCH');
COMMIT;