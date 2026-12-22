INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'MOS.HIS_SPECIALIST_EXAM.INVITE_VALID_HOURS',
       NULL,
       NULL,
       'Số giờ hiệu lực của lời mời hội chẩn / khám chuyên khoa tính từ thời gian mời. Quá hạn thì không được duyệt (vẫn được từ chối). Không áp dụng khám tiền mê.' || CHR(13) || CHR(10) ||
       '- Số nguyên dương (VD 24): số giờ hiệu lực.' || CHR(13) || CHR(10) ||
       '- Trống, 0 hoặc không phải số dương: Không giới hạn như hiện tại.',
       '01550',
       NULL,
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SPECIALIST_EXAM.INVITE_VALID_HOURS')
/
COMMIT
/