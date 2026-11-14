INSERT INTO HIS_CONFIG (KEY, DESCRIPTION) VALUES ('HIS.Desktop.Plugins.ExamServiceReqExecute.EnableByExamType',
'Cấu hình bật/tắt các nút xử trí khám dựa vào loại khám (khám chính/khám phụ) hay không' || CHR(13) || CHR(10) ||
'1: Có. Nếu là khám chính thì disable radio “Hoàn thành khám”. Nếu là khám phụ thì disable radio “Nhập viện” và “Kết thúc điều trị' || CHR(13) || CHR(10) ||
'Khác 1: Không');

COMMIT;