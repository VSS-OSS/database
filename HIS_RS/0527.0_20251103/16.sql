UPDATE HIS_CONFIG
SET DESCRIPTION =
    '- 1: Tự động khóa viện phí sau khi kết thúc điều trị nếu hồ sơ có số tiền bệnh nhân phải trả bằng 0.' || CHR(13) || CHR(10) ||
    '- 2: Tự động khóa viện phí sau khi kết thúc điều trị nếu hồ sơ có số tiền bệnh nhân phải trả bằng 0 với các đối tượng khác BHYT, không tự động khóa viện phí với đối tượng BHYT.' || CHR(13) || CHR(10) ||
    '- 0: Không tự động'
WHERE KEY = 'MOS.HIS_TREATMENT.AUTO_LOCK_AFTER_FINISH_IF_HAS_NO_PATIENT_PRICE';
COMMIT;
