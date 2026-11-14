INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.DebateDiagnostic.IsDefaultTracking', null, 'Tùy chọn hiển thị mặc định tờ điều trị khi tạo biên bản hội chẩn hay không'|| CHR(13) || CHR(10) ||
'- 1: Khi tạo biên bản hội chẩn, mặc định hiển thị tờ điều trị tương ứng với ngày hội chẩn' || CHR(13) || CHR(10) ||
'- Khác 1: Không mặc định' 
, 'HIS.Desktop.Plugins.DebateDiagnostic');

commit;