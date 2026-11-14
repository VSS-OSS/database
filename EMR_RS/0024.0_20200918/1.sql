INSERT INTO EMR_CONFIG(KEY, DESCRIPTION) 
VALUES ('EMR.VIEW_PACS_URL_FORMAT', ('Định dạng URL hiển thị ảnh PACS, khai báo định dạng:' || CHR(13) || CHR(10) || 
'http://patientpacs.gensign.vn:1111/Worklist.aspx?doctor=view' || '&' || 'Ma_benh_nhan=<#PATIENT_CODE;>' || '&' || 'AccessNumber=<#HIS_CODE;>' || '&' || 'Bat_dau=<#DOCUMENT_TIME;>'
|| CHR(13) || CHR(10) || CHR(13) || CHR(10) || 
'Trong đó: <#PATIENT_CODE;>, <#HIS_CODE;>, <#DOCUMENT_TIME;> là các biến, sẽ được thay thế bằng thông tin tương ứng của văn bản ký điện tử.'
|| CHR(13) || CHR(10) || 
'Các biến được hỗ trợ:'
|| CHR(13) || CHR(10) ||
'- <#DOCUMENT_TIME;>: Thời gian văn bản '
|| CHR(13) || CHR(10) ||
'- <#DOCUMENT_DATE;>: Ngày văn bản (dữ liệu định dạng yyyyMMdd)'
|| CHR(13) || CHR(10) ||
'- <#HIS_CODE;>: Mã HIS'
|| CHR(13) || CHR(10) ||
'- <#PATIENT_CODE;>: Mã bệnh nhân'
|| CHR(13) || CHR(10) ||
'- <#TREATMENT_CODE;>: Mã điều trị'
));

commit;