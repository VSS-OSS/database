INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.WarningOverTotalPatientPrice__IsCheckOutpatient', '0',
'Bật cảnh báo vượt tạm ứng cho BN điều trị ngoại trú (chỉ định + kê đơn)'|| CHR(13) || CHR(10) ||
'1: bật' || CHR(13) || CHR(10) ||
'Khác 1: tắt', '01336',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.WarningOverTotalPatientPrice__IsCheckOutpatient');
COMMIT;