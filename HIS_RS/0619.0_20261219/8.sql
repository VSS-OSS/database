INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.QD_130_BYT.EXPORT_XML_IN_TREATMENT',
       '',
       '',
       'Xuất XML 130 (QĐ 130/4750, QĐ 3176) cho hồ sơ CHƯA KẾT THÚC ĐIỀU TRỊ để kiểm tra, ở màn Xuất XML 130.' || CHR(13) || CHR(10) ||
       '- 1: Hồ sơ chưa kết thúc điều trị (kể cả kết thúc lưu tạm, mở lại hồ sơ) vẫn xuất được bằng nút Xuất XML, menu Xuất XML, menu "Xuất XML (không bao gồm giám định y khoa)", nút XML 3176 và cột Xem XML. Tệp có đuôi _DANG_DIEU_TRI, chỉ dùng để kiểm tra, không dùng gửi cổng BHXH. Hồ sơ chưa có thời gian ra viện thì XML1 để trống ngày ra, kết quả điều trị, loại ra viện, ngày thanh toán, năm/tháng quyết toán và không có XML7; không xuất XML12 (giám định y khoa) cho hồ sơ này. Hồ sơ đã kết thúc, gửi cổng, xuất thông tuyến, xuất gộp, xuất Excel: như cũ. Máy trạm cần thư viện His.Bhyt.ExportXml.XML130 chép kèm bản vá (bản 2.412) hoặc bản từ 28/10/2026 (bản mới).' || CHR(13) || CHR(10) ||
       '- Khác 1 hoặc để trống: Như hiện tại - hồ sơ chưa kết thúc điều trị báo "Hồ sơ chưa có thời gian khóa viện phí", không xuất.',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.ExportXmlQD130',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.QD_130_BYT.EXPORT_XML_IN_TREATMENT');
COMMIT;