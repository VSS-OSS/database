UPDATE EMR_CONFIG SET DESCRIPTION = 'Cấu hình URL để mở ra màn hình hiển thị ảnh PACS từ bệnh án điện tử. Giá trị điền theo định dạng: http://url_do_pacs_cung_cap<#KEY_DU_LIEU;>' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'Trong đó:' || CHR(13) || CHR(10) || 
'- http://url_do_pacs_cung_cap là URL do hệ thống PACS cung cấp' || CHR(13) || CHR(10) || 
'- <#KEY_DU_LIEU;> là các key dữ liệu mà hệ thống cung cấp, triển khai tự điền vào theo nhu cầu sử dụng, bao gồm:' || CHR(13) || CHR(10) || 
'+ <#DOCUMENT_TIME;>: Thời gian văn bản ' || CHR(13) || CHR(10) || 
'+ <#DOCUMENT_DATE;>: Ngày văn bản (dữ liệu định dạng yyyyMMdd)' || CHR(13) || CHR(10) || 
'+ <#HIS_CODE;>: Mã HIS' || CHR(13) || CHR(10) || 
'+ <#PATIENT_CODE;>: Mã bệnh nhân' || CHR(13) || CHR(10) || 
'+ <#TREATMENT_CODE;>: Mã điều trị' || CHR(13) || CHR(10) || 
'+ <#SERE_SERV_ID;>: ID của bản ghi chi tiết dịch vụ trong y lệnh được chỉ định' || CHR(13) || CHR(10) || 
'+ <#SERVICE_REQ_CODE;>: Mã y lệnh (mã chỉ định)' || CHR(13) || CHR(10) || CHR(13) || CHR(10) || 
'Vd: http://patientpacs.gensign.vn:1111/Worklist.aspx?doctor=view'|| '&' || 'Ma_benh_nhan=<#PATIENT_CODE;>' || '&' || 'AccessNumber=<#HIS_CODE;>' || '&' || 'Bat_dau=<#DOCUMENT_TIME;>'
WHERE KEY = 'EMR.VIEW_PACS_URL_FORMAT';