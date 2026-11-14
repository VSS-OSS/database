INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_BID.ALLOW_ZERO_AMOUNT_IMPORT', '',
'Cho phép import dòng số lượng = 0 và trùng mã thuốc/vật tư trong cùng gói thầu (phục vụ đẩy dữ liệu TT12 lên cổng BHYT)'|| CHR(13) || CHR(10) ||
'1: Bật cho phép import dòng có số lượng = 0 và trùng mã thuốc/vật tư trong cùng gói thầu.' || CHR(13) || CHR(10) ||
'0 hoặc không cấu hình: Không cho phép', '01287',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_BID.ALLOW_ZERO_AMOUNT_IMPORT');
COMMIT;