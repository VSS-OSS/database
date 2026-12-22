INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.ApprovaleDebate.ContentLabelOption',
       '0',
       '0',
       'Nhãn 3 ô nội dung ở màn Duyệt hội chẩn. Chỉ đổi nhãn, không đổi dữ liệu.' || CHR(13) || CHR(10) ||
       '- 1: Quá trình bệnh lý, khám lâm sàng, tiền sử / Chẩn đoán, nguyên nhân, tiên lượng / Kết luận/Phương pháp điều trị.' || CHR(13) || CHR(10) ||
       '- Khác 1: Ý kiến bác sĩ hội chẩn / Diễn biến / PP xử lý như hiện tại.',
       '01547',
       'HIS.Desktop.Plugins.ApprovaleDebate',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ApprovaleDebate.ContentLabelOption')
/
COMMIT
/