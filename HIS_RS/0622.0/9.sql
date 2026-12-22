INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.DebateDiagnostic.IsFillDiscussionFromApproval',
       '0',
       '0',
       'Tạo biên bản hội chẩn.' || CHR(13) || CHR(10) ||
       '- 1: Khi thêm mới, tự điền đầy đủ vào Ý kiến thảo luận nội dung duyệt và tên BS duyệt của các phiếu mời hội chẩn đã duyệt chưa lập biên bản; Ý kiến thảo luận không giới hạn 2000 ký tự.' || CHR(13) || CHR(10) ||
       '- Khác 1: Như hiện tại.',
       '01548',
       'HIS.Desktop.Plugins.DebateDiagnostic',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.DebateDiagnostic.IsFillDiscussionFromApproval')
/
COMMIT
/