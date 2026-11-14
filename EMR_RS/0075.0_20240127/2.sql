INSERT INTO EMR_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) 
SELECT 'EMR.EMR_TREATMENT.STORED_MUST_REQ_TO_VIEW', '', 
'Cấu hình hệ thống khi bệnh án đã lưu trữ sẽ phải mượn mới xem được.'|| CHR(13) || CHR(10) ||
'- Giá trị 1: Phải mượn' || CHR(13) || CHR(10) ||
'- Khác 1: Không cần mượn', 'MOS.Integrate.Emr'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM EMR_CONFIG WHERE KEY = 'EMR.EMR_TREATMENT.STORED_MUST_REQ_TO_VIEW');
commit;