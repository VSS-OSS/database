INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.ACS_USER.PasswordComplexity.Require', '',
'Bật/tắt bắt buộc chuẩn độ phức tạp mật khẩu toàn viện' || CHR(13) || CHR(10) ||
'1: bật' || CHR(13) || CHR(10) ||
'Khác 1: tắt', '01319', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.ACS_USER.PasswordComplexity.Require');
COMMIT;
