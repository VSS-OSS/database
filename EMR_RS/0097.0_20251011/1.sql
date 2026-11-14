UPDATE EMR_CONFIG
SET DESCRIPTION = 
'Tùy chọn in văn bản sử dụng wartermark.' || CHR(13) || CHR(10) ||
'- giá trị 1: hiển thị watermark ở màn hình chi tiết bệnh án  và màn hình in' || CHR(13) || CHR(10) ||
'- giá trị 2: Chỉ hiển thị watermark ở màn hình chi tiết bệnh án' || CHR(13) || CHR(10) ||
'- Khác giá trị 1,2 : không hiển thị watermark.'
WHERE KEY = 'EMR.DOCUMENT.PRINT_USING_WARTERMARK.OPTION';
COMMIT;



