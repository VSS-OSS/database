INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES ('MOS.HIS_TREATMENT.IS_USING_EXAM_SUB_ICD_WHEN_FINISH','0','Tùy chọn lấy thông tin bệnh phụ khi xử trí kết thúc điều trị trong màn hình "Xử lý khám"' || CHR(13) || CHR(10) ||
'1: Bệnh phụ của hồ sơ luôn lấy theo trường "Bệnh phụ" ở màn hình "Xử lý khám"' || CHR(13) || CHR(10) ||
'Khác 1: Chẩn đoán phụ của hồ sơ điều trị sẽ được tổng hợp từ các chẩn đoán phụ, chẩn đoán chính của tất cả các y lệnh và không chứa chẩn đoán chính của hồ sơ điều trị.',',HIS.Desktop.Plugins.ExamServiceReqExecute,');

--Cập nhật cấu hình cho Yên Lập, Tân Sơn, ĐK Thành Phố Thái Bình
UPDATE HIS_CONFIG SET VALUE = '1' WHERE KEY = 'MOS.HIS_TREATMENT.IS_USING_EXAM_SUB_ICD_WHEN_FINISH' AND EXISTS (SELECT 1 FROM HIS_BRANCH WHERE HEIN_MEDI_ORG_CODE IN ('25012', '25045', '34002'));

COMMIT;