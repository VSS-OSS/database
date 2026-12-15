-- Dong bo tu SVN Database HIS_RS/0620.0_20261205/1.sql (r13191, dieplv1, Dec 05)
UPDATE HIS_CONFIG SET DESCRIPTION =
'Ghi diễn biến, phương pháp xử lý vào tờ điều trị khi duyệt hội chẩn (chức năng Duyệt hội chẩn).' || CHR(13) || CHR(10) ||
'- Rỗng hoặc 1: Hiện ô "Ghi diễn biến, PP xử lý vào tờ điều trị", mặc định tích.' || CHR(13) || CHR(10) ||
'- 0: Hiện ô, mặc định không tích.' || CHR(13) || CHR(10) ||
'- 2: Ẩn ô cùng hai ô Diễn biến, PP xử lý; duyệt hội chẩn không ghi tờ điều trị.' || CHR(13) || CHR(10) ||
'- 3: Hiện hai ô Diễn biến, PP xử lý để điền; khi duyệt chỉ lưu Diễn biến, PP xử lý trên phiếu hội chẩn, không ghi vào tờ điều trị (không sửa tờ mời hội chẩn, không tạo tờ mới).'
WHERE KEY = 'HIS.Desktop.Plugins.ApprovaleDebate.WriteTrackingOption';

COMMIT;
