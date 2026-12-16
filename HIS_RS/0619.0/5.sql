-- Viec TK-714 (BV Phu san Me Kong): Xu ly kham tu dien thong tin kham tu lan kham truoc gan nhat cua benh nhan, tru chan doan.
-- Them khoa cau hinh HIS.Desktop.Plugins.ExamServiceReqExecute.IsAutoSetExamInforByPreviousExam (mac dinh 0 = tat).
-- Chay lai nhieu lan duoc. Moi cau mot khoi ket thuc bang dau / de chay bang DUTools.

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.ExamServiceReqExecute.IsAutoSetExamInforByPreviousExam',
       '0',
       '0',
       'Mở màn Xử lý khám cho khám chính chưa lưu xử lý khám thì tự điền thông tin khám từ lần khám gần nhất đã lưu của cùng bệnh nhân, trừ chẩn đoán.' || CHR(13) || CHR(10) ||
       '- 1: Có. Điền lý do khám, quá trình bệnh lý, tiền sử, khám toàn thân, khám bộ phận, tóm tắt CLS, phương pháp điều trị, chú ý, hướng điều trị, xếp loại KSK, trường hợp bệnh, ngày/giờ thứ của bệnh, dấu hiệu sinh tồn (thời gian đo là giờ hiện tại). Không lấy chẩn đoán sơ bộ, chẩn đoán chính, phụ, nguyên nhân ngoài, YHCT và thời gian bắt đầu. Hiện dòng "Thông tin được lấy từ lần khám ngày ... – phòng ...". Chỉ ghi khi bấm Lưu. Bật cùng khóa HIS.Desktop.Plugins.ExamServiceReqExecute.IsAutoSetExamInforByPreviousTreatmentInCaseOfOutPatient thì dùng khóa này.' || CHR(13) || CHR(10) ||
       '- Khác 1: Không tự điền (như hiện tại).',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.ExamServiceReqExecute',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ExamServiceReqExecute.IsAutoSetExamInforByPreviousExam')
/

COMMIT
/
