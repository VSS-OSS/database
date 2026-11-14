INSERT INTO EMR_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) 
SELECT 'EMR.EMR_DOCUMENT.PATIENT_SIGN_FIRST.OPTION', '', 
'Cấu hình hệ thống bắt buộc bệnh nhân ký đầu tiên nếu có khai báo bệnh nhân ký.'|| CHR(13) || CHR(10) ||
'- Giá trị 1: Bắt buộc.' || CHR(13) || CHR(10) ||
'- Khác 1: Không bắt buộc.', ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM EMR_CONFIG WHERE KEY = 'EMR.EMR_DOCUMENT.PATIENT_SIGN_FIRST.OPTION');
commit;