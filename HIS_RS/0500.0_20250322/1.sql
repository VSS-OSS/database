INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.HIS_PATIENT.CCCD_NUMBER.CHECK_DUPLICATION', '', 
'Cấu hình kiểm tra khi tiếp đón bệnh nhân mới dùng số CCCD của bệnh nhân cũ'|| CHR(13) || CHR(10) ||
'- 1: Chặn' || CHR(13) || CHR(10) ||
'- 2: Cảnh báo' || CHR(13) || CHR(10) ||
'- Khác 1, 2: Không chặn, cảnh báo và không bắt buộc nhập số CCCD', '01155',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_PATIENT.CCCD_NUMBER.CHECK_DUPLICATION');

commit;