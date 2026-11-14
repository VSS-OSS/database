INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.HIS_TREATMENT.FINISH.MUST_APPROVE_ALL_RATION', '0', 'Tùy chọn chặn kết thúc điều trị (Với bệnh nhân diện điều trị không phải là Khám) khi chưa duyệt suất ăn:'|| CHR(13) || CHR(10) ||
'- 0: Không chặn.'|| CHR(13) || CHR(10) ||
'- 1: Cảnh báo.'|| CHR(13) || CHR(10) ||
'- 2: Chặn.'
, 'HIS.Desktop.Plugins.TreatmentFinish');

COMMIT;