UPDATE EMR_CONFIG SET 
DESCRIPTION = 'Tùy chọn ký bệnh nhân: '|| CHR(13) || CHR(10) || 
'- 1: Ký bằng tab thẻ.' || CHR(13) || CHR(10) || 
'- 2: Ký bằng vân tay.' || CHR(13) || CHR(10) || 
'- 3: Ký bằng bảng ký.'
WHERE KEY = 'EMR.EMR_DOCUMENT.PATIENT_SIGN.OPTION';
COMMIT;