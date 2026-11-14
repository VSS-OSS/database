INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_TREATMENT.PAYLATER_WARNING.DETERMINE_OPTION', '0',
'Căn cứ xác định hồ sơ diện thu sau để cảnh báo viện phí:' || CHR(13) || CHR(10) ||
'0 / trống = tắt toàn bộ tính năng, hệ thống chạy như hiện tại;' || CHR(13) || CHR(10) ||
'1 = chỉ căn cứ theo y lệnh, hồ sơ là diện thu sau khi có ít nhất một y lệnh còn hiệu lực được tích thu sau (HIS_SERVICE_REQ.IS_NOT_REQUIRE_FEE khác 0);' || CHR(13) || CHR(10) ||
'2 = chỉ căn cứ theo dấu cấp cứu của hồ sơ (HIS_TREATMENT.IS_EMERGENCY);' || CHR(13) || CHR(10) ||
'3 = thỏa một trong hai căn cứ trên;' || CHR(13) || CHR(10) ||
'4 = căn cứ theo đánh dấu cho nợ viện phí trên hồ sơ (HIS_TREATMENT.OWE_TYPE_ID có giá trị)', '01433', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TREATMENT.PAYLATER_WARNING.DETERMINE_OPTION');

COMMIT;