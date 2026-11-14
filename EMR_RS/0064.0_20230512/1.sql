INSERT INTO EMR_CONFIG (KEY, DESCRIPTION, MODULE_LINKS, DEFAULT_VALUE) SELECT 
'EMR.DOCUMENT.SAVE_FOLDER_FORMAT',
'Cấu hình khai báo tên folder lưu file văn bản theo các key. Giá trị khai báo theo dạng key các ký tự không thuộc key sẽ giữ nguyên. Lưu ý: Không được sử dụng các ký tự đặc biệt #,%,&,{,},\,<,>,*,?,/,$,!,'',",:,@,+,`,|,='  || CHR(13) || CHR(10) || 
'- <#TREATMENT_CODE;>: Mã hồ sơ' || CHR(13) || CHR(10) ||
'- <#PATIENT_CODE;>: Mã bệnh nhân' || CHR(13) || CHR(10) ||
'- <#PATIENT_NAME;>: Tên bệnh nhân' || CHR(13) || CHR(10) ||
'- <#PATIENT_DOB_SHORT;>: Ngày tháng năm sinh theo định dạng ddMMyyyy',
'',
'<#TREATMENT_CODE;>'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM EMR_CONFIG WHERE KEY = 'EMR.DOCUMENT.SAVE_FOLDER_FORMAT');
COMMIT;