INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'His.LeaveDay.AllowBhxhLeaveOver30days', '',
'Mô tả: Cho phép nghỉ hưởng BHXH nhiều hơn 30 ngày'|| CHR(13) || CHR(10) ||
'1: Cho phép' || CHR(13) || CHR(10) ||
'Khác 1: Không cho phép', '01197',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'His.LeaveDay.AllowBhxhLeaveOver30days');
COMMIT;