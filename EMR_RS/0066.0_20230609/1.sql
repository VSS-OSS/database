INSERT INTO EMR_CONFIG (KEY, DESCRIPTION, MODULE_LINKS, DEFAULT_VALUE)
SELECT 'EMR.EMR_DOCUMENT.WARTERMARK.VALUE_OPTION',
'Cấu hình khai báo nội dung watermark theo các key. Giá trị khai báo theo dạng key các ký tự không thuộc key sẽ giữ nguyên'  || CHR(13) || CHR(10) || 
'- <#DOCUMENT_CODE;> : Mã văn bản' || CHR(13) || CHR(10) ||
'- <#DOCUMENT_NAME;> : Tên văn bản' || CHR(13) || CHR(10) ||
'- <#TREATMENT_CODE;> : Mã hồ sơ điều trị' || CHR(13) || CHR(10) ||
'- <#LOGINNAME;> : Tài khoản đăng nhập' || CHR(13) || CHR(10) ||
'- <#USER_NAME;> : Tên tài khoản đăng nhập' || CHR(13) || CHR(10) ||
'- <#TIME_NOW;> : Thời gian hiện tại (định dạng dd/MM/yyyy HH:mm:ss)' || CHR(13) || CHR(10) ||
'- <#CREATE_TIME_STR;> : Thời gian tạo (định dạng dd/MM/yyyy HH:mm:ss)',
'',
'<#LOGINNAME;> - <#USER_NAME;> - <#TIME_NOW;>'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM EMR_CONFIG WHERE KEY = 'EMR.EMR_DOCUMENT.WARTERMARK.VALUE_OPTION');
COMMIT;