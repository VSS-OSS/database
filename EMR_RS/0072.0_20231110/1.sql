INSERT INTO EMR_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS,VALUE) VALUES ('EMR.EMR_TREATMENT.APPROVAL_SIGN.SIGN_DISPLAY_OPTION','',
'Cấu hình chế độ hiển thị chữ ký duyệt bệnh án.' || CHR(13) || CHR(10) ||
'- Giá trị 1: Chỉ hiển thị thông tin ký (người ký, thời gian ký, ...), không hiển thị ảnh chữ ký.' || CHR(13) || CHR(10) ||
'- Giá trị 2: Chỉ hiển thị hiển thị ảnh chữ ký, không thông tin ký (người ký, thời gian ký, ...).' || CHR(13) || CHR(10) ||
'- Giá trị 3: Không hiển thị (cả thông tin ký và ảnh chữ ký).' || CHR(13) || CHR(10) ||
'- Khác: Hiển thị cả thông tin ký và ảnh chữ ký.','EMR.Desktop.Plugins.EmrTreatmentList',
(SELECT NVL(VALUE, DEFAULT_VALUE) FROM EMR_CONFIG WHERE KEY ='EMR.EMR_SIGN.SIGN_DISPLAY_OPTION'));
commit;

INSERT INTO EMR_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS,VALUE) VALUES ('EMR.EMR_TREATMENT.APPROVAL_SIGN.SIGN_INFO_DISPLAY_OPTION','',
'Cấu hình thông tin hiển thị trên chữ ký khi ký duyệt bệnh án' || CHR(13) || CHR(10) ||
'- Giá trị 1: Hiển thị đầy đủ "Tên người ký", "Thời gian ký", "Địa điểm ký", "Chức danh".' || CHR(13) || CHR(10) ||
'- Giá trị 2: Chỉ hiển thị "Tên người ký", "Chức danh" (hiển thị trên 2 dòng).' || CHR(13) || CHR(10) ||
'- Giá trị 3: Chỉ hiển thị "Tên người ký", "Thời gian ký", "Địa điểm ký".' || CHR(13) || CHR(10) ||
'- Giá trị 4: Chỉ hiển thị "Tên người ký", "Thời gian ký", "Chức danh".' || CHR(13) || CHR(10) ||
'- Giá trị 5: Chỉ hiển thị "Tên người ký", "Chức danh", "Địa điểm ký".','EMR.Desktop.Plugins.EmrTreatmentList',
(SELECT NVL(VALUE, DEFAULT_VALUE) FROM EMR_CONFIG WHERE KEY ='EMR.EMR_SIGN.SIGN_INFO_DISPLAY_OPTION'));
commit;