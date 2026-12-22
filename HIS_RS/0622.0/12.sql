INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'MOS.HIS_SPECIALIST_EXAM.IS_LOCK_APPROVAL_AFTER_DEBATE',
       '0',
       '0',
       'Khóa sửa/hủy duyệt phiếu mời hội chẩn.' || CHR(13) || CHR(10) ||
       '- 1: Hồ sơ đã có biên bản hội chẩn tạo từ thời gian mời trở về sau thì khoa được mời không được sửa, không được hủy duyệt.' || CHR(13) || CHR(10) ||
       '- Khác 1: Như hiện tại.',
       '01551',
       NULL,
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SPECIALIST_EXAM.IS_LOCK_APPROVAL_AFTER_DEBATE')
/
COMMIT
/