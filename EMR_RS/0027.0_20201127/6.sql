WHENEVER SQLERROR EXIT FAILURE

INSERT INTO EMR_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('EMR.EMR_SIGN.PLACE_SIGN_OPTION','1','Tùy chọn cách lấy địa điểm ký:' || CHR(13) || CHR(10) || 
'1 - Lấy theo thông tin "đơn vị" trong dữ liệu "người ký" (DEPARTMENT_NAME trong EMR_SIGNER).' || CHR(13) || CHR(10) || 
'2 - Lấy theo thông tin Khoa người dùng đang làm việc.' || CHR(13) || CHR(10) || 
'3 - Nếu có thông tin Khoa người dùng đang làm việc thì lấy, còn không có thì lấy theo thông tin "Đơn vị" trong "người ký" (DEPARTMENT_NAME trong EMR_SIGNER).' || CHR(13) || CHR(10) || 
'Mặc định 1.');

COMMIT;