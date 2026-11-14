INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_SERVICE_REQ.PAYLATER_WARNING.ON_SAVE_OPTION', '0',
'Mức cảnh báo viện phí khi lưu đơn thuốc và phiếu chỉ định:' || CHR(13) || CHR(10) ||
'0 / trống = không cảnh báo;' || CHR(13) || CHR(10) ||
'1 = cảnh báo cho biết, vẫn lưu thành công;' || CHR(13) || CHR(10) ||
'2 = chặn hẳn, không cho lưu khi còn nợ', '01434', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERVICE_REQ.PAYLATER_WARNING.ON_SAVE_OPTION');

COMMIT;