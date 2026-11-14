INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_TREATMENT.PAYLATER_WARNING.ON_FINISH_OPTION', '0',
'Mức cảnh báo viện phí khi kết thúc hồ sơ:' || CHR(13) || CHR(10) ||
'0 / trống = không cảnh báo, giữ nguyên hành vi hiện tại;' || CHR(13) || CHR(10) ||
'1 = cảnh báo có xác nhận, người dùng xác nhận thì cho kết thúc;' || CHR(13) || CHR(10) ||
'2 = chặn hẳn, không cho kết thúc khi còn nợ', '01435', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TREATMENT.PAYLATER_WARNING.ON_FINISH_OPTION');

COMMIT;