INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.AUTO_APPROVED_WHEN_ASSIGN_IN_PROCESS_SURGERY', '',
'Tự động duyệt mổ chỉ định dịch vụ trong khi xử lý phẫu thuật thủ thuật(chỉ định cùng kíp, khác kíp tự động duyệt)'|| CHR(13) || CHR(10) ||
'   Giá trị 1: tự động duyệt' || CHR(13) || CHR(10) ||
'   Khác 1 Không tự động', '01226',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.AUTO_APPROVED_WHEN_ASSIGN_IN_PROCESS_SURGERY');
COMMIT;