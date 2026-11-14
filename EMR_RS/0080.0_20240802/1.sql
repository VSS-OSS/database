INSERT INTO EMR_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) 
SELECT 'EMR.EMR_DOCUMENT.DELETE_FILE_OPTION', '', 
'Cấu hình hệ thống khai báo cơ chế xóa file khi hủy văn bản.'|| CHR(13) || CHR(10) ||
'- Giá trị 1: Xóa hoàn toàn văn bản' || CHR(13) || CHR(10) ||
'- Khác 1: Không xóa văn bản mà chỉ hủy văn bản.', ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM EMR_CONFIG WHERE KEY = 'EMR.EMR_DOCUMENT.DELETE_FILE_OPTION');
commit;