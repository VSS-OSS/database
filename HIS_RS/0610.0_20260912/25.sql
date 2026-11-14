-- Bật hiển thị Mức độ (Thường/Khẩn) trên Mời hội chẩn, Mời khám chuyên khoa
INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.SpecialistExam.IsUseUrgency', '',
'Bật hiển thị Mức độ (Thường/Khẩn) trên màn Mời hội chẩn, Mời khám chuyên khoa và cột/trường lọc Mức độ trên màn Danh sách duyệt hội chẩn, Danh sách duyệt khám chuyên khoa.'|| CHR(13) || CHR(10) ||
'1: bật' || CHR(13) || CHR(10) ||
'Khác 1 hoặc để trống: tắt', '01403',  'HIS.Desktop.Plugins.InviteConsultation, HIS.Desktop.Plugins.InviteSpecialistExam, HIS.Desktop.Plugins.ApprovaleDebateList, HIS.Desktop.Plugins.ExamSpecialist'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.SpecialistExam.IsUseUrgency');
COMMIT;
