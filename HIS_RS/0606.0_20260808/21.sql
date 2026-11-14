INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_TREATMENT.FINISH.CHRONIC_CHANGE_TREATMENT_TYPE_OPTION', '',
'Mô tả: khi tích chọn "Mãn tính" tại giao diện Kết thúc điều trị thì tự động chuyển diện điều trị của đợt điều trị sang "Điều trị ngoại trú" (để quy tắc sinh MA_LOAI_KCB của XML1 QĐ130 tự cho 05/08). Bỏ tích thì thu hồi lại bản ghi diện điều trị vừa sinh'|| CHR(13) || CHR(10) ||
' - 1: Áp dụng'|| CHR(13) || CHR(10) ||
' - Khác 1: Không áp dụng (mặc định)', '01366',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TREATMENT.FINISH.CHRONIC_CHANGE_TREATMENT_TYPE_OPTION');
COMMIT;