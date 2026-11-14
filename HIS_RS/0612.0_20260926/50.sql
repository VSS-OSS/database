INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_TREATMENT.PAYLATER_WARNING.MIN_DEBT_AMOUNT', '0',
'Ngưỡng tiền bắt đầu cảnh báo viện phí, chỉ cảnh báo khi số tiền còn nợ lớn hơn giá trị này:' || CHR(13) || CHR(10) ||
'0 / trống = cảnh báo mọi khi còn nợ;' || CHR(13) || CHR(10) ||
'Lớn hơn 0 = chỉ cảnh báo khi số tiền còn nợ lớn hơn giá trị này, tránh cảnh báo vì vài đồng lẻ do làm tròn', '01436', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TREATMENT.PAYLATER_WARNING.MIN_DEBT_AMOUNT');

COMMIT;