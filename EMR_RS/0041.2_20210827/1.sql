UPDATE EMR_CONFIG 
set DESCRIPTION='1 - Hiển thị đầy đủ "Tên người ký", "Thời gian ký", "Địa điểm ký", "Chức danh"
' || CHR(13) || CHR(10) ||
'2 - Chỉ hiển thị "Tên người ký", "Chức danh" (hiển thị trên 2 dòng)
' || CHR(13) || CHR(10) ||
'3 - Chỉ hiển thị "Tên người ký", "Thời gian ký", "Địa điểm ký"
' || CHR(13) || CHR(10) ||
'4 - Chỉ hiển thị "Tên người ký", "Thời gian ký", "Chức danh"
'
where key ='EMR.EMR_SIGN.SIGN_INFO_DISPLAY_OPTION';
commit;