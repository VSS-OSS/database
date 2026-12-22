INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.DebateDiagnostic.IsPathologicalProcessInHistory',
       '0',
       '0',
       'Tạo biên bản hội chẩn.' || CHR(13) || CHR(10) ||
       '- 1: Khi thêm mới, Quá trình bệnh lý của y lệnh khám điền vào tab Tóm tắt tiền sử bệnh (cùng Tiền sử); tab Tóm tắt diễn biến bệnh, quá trình điều trị, chăm sóc không điền từ y lệnh khám.' || CHR(13) || CHR(10) ||
       '- Khác 1: Như hiện tại.',
       '01552',
       'HIS.Desktop.Plugins.DebateDiagnostic',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.DebateDiagnostic.IsPathologicalProcessInHistory')
/
COMMIT
/