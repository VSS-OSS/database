INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.WarningOver15PercentBaseSalary__IsCheckExam', '0',
'Bật cảnh báo BN khám khi tổng chi phí vượt 15% lương cơ bản (chỉ định + kê đơn)'|| CHR(13) || CHR(10) ||
'1: bật' || CHR(13) || CHR(10) ||
'Khác 1: tắt', '01337',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.WarningOver15PercentBaseSalary__IsCheckExam');
COMMIT;