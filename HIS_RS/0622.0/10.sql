INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.DebateDiagnostic.AutoCreateTrackingOption',
       '0',
       '0',
       'Tạo biên bản hội chẩn.' || CHR(13) || CHR(10) ||
       '- 1: Khi thêm mới, ô Tự động tạo tờ điều trị được tích sẵn; tờ tạo ra có Diễn biến "Hội chẩn {khoa} đã duyệt phiếu mời hội chẩn. Kết luận: ... Hướng điều trị: ... BS duyệt: ...".' || CHR(13) || CHR(10) ||
       '- Khác 1: Như hiện tại.',
       '01549',
       'HIS.Desktop.Plugins.DebateDiagnostic',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.DebateDiagnostic.AutoCreateTrackingOption')
/
COMMIT
/