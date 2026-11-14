INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.ApprovaleDebate.WriteTrackingOption', '',
'Ghi diễn biến, phương pháp xử lý vào tờ điều trị khi duyệt hội chẩn (chức năng Duyệt hội chẩn).' || CHR(13) || CHR(10) ||
'- Rỗng hoặc 1: Hiện ô "Ghi diễn biến, PP xử lý vào tờ điều trị", mặc định tích.' || CHR(13) || CHR(10) ||
'- 0: Hiện ô, mặc định không tích.' || CHR(13) || CHR(10) ||
'- 2: Ẩn ô cùng hai ô Diễn biến, PP xử lý; duyệt hội chẩn không ghi tờ điều trị.',
'01465', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ApprovaleDebate.WriteTrackingOption');


INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.ApprovaleDebate.IsHideApproveAndSign', '',
'Bỏ ký số Phiếu duyệt hội chẩn (Mps000513) ở chức năng Duyệt hội chẩn.' || CHR(13) || CHR(10) ||
'- 1: Ẩn nút "Duyệt và ký (Ctrl K)", ô "In văn bản đã ký", bỏ phím tắt Ctrl K; nút In phiếu duyệt hội chẩn chỉ in, không ký.' || CHR(13) || CHR(10) ||
'- Khác 1: Như hiện tại.',
'01466', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ApprovaleDebate.IsHideApproveAndSign');

COMMIT;