WHENEVER SQLERROR EXIT FAILURE

UPDATE EMR_CONFIG SET DESCRIPTION = '1 - Hiển thị đầy đủ "Tên người ký", "Thời gian ký", "Địa điểm ký", "Chức danh"' || CHR(13) || CHR(10) || 
'2 - Chỉ hiển thị "Tên người ký", "Chức danh" (hiển thị trên 2 dòng)' || CHR(13) || CHR(10) || 
'3 - Chỉ hiển thị "Tên người ký", "Thời gian ký", "Địa điểm ký"' WHERE KEY = 'EMR.EMR_SIGN.SIGN_INFO_DISPLAY_OPTION'
;

COMMIT;