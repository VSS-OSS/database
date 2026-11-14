INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_SERVICE.SERVICE_CODE_OPTION', '',
'Cấu hình tự động sinh mã thuốc, vật tư, máu, dịch vụ kỹ thuật:'|| CHR(13) || CHR(10) ||
'1: Mã dịch vụ có dạng XY. Trong đó:' || CHR(13) || CHR(10) ||
'   - X: 3 chữ cái đầu của tên dịch vụ(Viết hoa và không dấu)' || CHR(13) || CHR(10) ||
'   - Y: số tự tăng bắt đầu bằng 0000' || CHR(13) || CHR(10) ||
'Khác 1: không tự động sinh mã.', '01241',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERVICE.SERVICE_CODE_OPTION');
COMMIT;