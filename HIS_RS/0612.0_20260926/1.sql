INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_SERE_SERV.BED_TEMP_POLICY_OPTION', '',
'Chính sách phân bổ ngày giường cho chi phí giường tạm tính. 1 = áp dụng quy tắc theo Biên bản 2885/BB-BM của BV Bạch Mai (ma trận khoa theo ngày, công khám thay giường ≤ 4h, giường ngoại khoa theo phẫu thuật, cộng 1 ngày khi chuyển viện).' || CHR(13) || CHR(10) ||
'Khác 1 = giữ cách tính hiện tại', '01417',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERE_SERV.BED_TEMP_POLICY_OPTION');
COMMIT;