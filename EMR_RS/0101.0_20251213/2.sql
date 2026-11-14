UPDATE EMR_CONFIG
SET DESCRIPTION =
    'Mô tả:' || CHR(13) || CHR(10) ||
    '1 - Hiển thị đầy đủ "Tên người ký", "Thời gian ký", "Địa điểm ký", "Chức danh"' || CHR(13) || CHR(10) ||
    '2 - Chỉ hiển thị "Tên người ký", "Chức danh" (hiển thị trên 2 dòng)' || CHR(13) || CHR(10) ||
    '3 - Chỉ hiển thị "Tên người ký", "Thời gian ký", "Địa điểm ký"' || CHR(13) || CHR(10) ||
    '4 - Chỉ hiển thị "Tên người ký", "Thời gian ký", "Chức danh"' || CHR(13) || CHR(10) ||
    '5 - chỉ hiển thị "Tên người ký", "Chức danh", "Địa điểm ký".' || CHR(13) || CHR(10) ||
    '6 - Hiển thị "Chức danh" "Tên người ký" (không có tiêu đề). Ví dụ: Bác sỹ CKII Nguyễn Văn A. Trong đó "Bác sỹ CKII", "Nguyễn Văn A" là thông tin chức danh, họ tên người ký.6 - Hiển thị "Chức danh" "Tên người ký" (không có tiêu đề). Ví dụ: Bác sỹ CKII Nguyễn Văn A. Trong đó "Bác sỹ CKII", "Nguyễn Văn A" là thông tin chức danh, họ tên người ký.' || CHR(13) || CHR(10) ||
	'7 -  Chỉ hiển thị "Tên người ký"'
WHERE KEY = 'EMR.EMR_SIGN.SIGN_INFO_DISPLAY_OPTION';
COMMIT;


