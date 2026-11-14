INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.QD_130_BYT.XML3.NGUOI_THUC_HIEN_XN_OPTION', '0',
'Cách lấy chỉ tiêu Người thực hiện (chỉ tiêu 34) của dịch vụ xét nghiệm trong XML3:' || CHR(13) || CHR(10) ||
'1 = gom đủ người lấy mẫu, người nhận mẫu, người xem xét kết quả, người trả kết quả và thành viên kíp;' || CHR(13) || CHR(10) ||
'Khác 1 hoặc để trống = giữ nguyên cách lấy hiện tại', '01437', 'HIS.Desktop.Plugins.ExportXmlQD130'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.QD_130_BYT.XML3.NGUOI_THUC_HIEN_XN_OPTION');

COMMIT;
