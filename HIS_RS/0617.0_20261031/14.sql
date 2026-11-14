INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
'HIS.QD_130_BYT.AUTO_EXPORT_XML_AFTER_48H',
'0',
'Tự động xuất XML 130 của hồ sơ điều trị nội trú, điều trị ngoại trú có số vào viện khi bệnh nhân vào khoa điều trị đủ 48 giờ (tính từ thời gian vào điều trị). 1: bật, màn XML 130 đang mở trên máy đã khai Thư mục lưu XML hồ sơ đủ 48 giờ sẽ 10 phút quét một lần và ghi file vào thư mục đó, mỗi hồ sơ một lần. Khác 1: tắt.',
'01491',
'HIS.Desktop.Plugins.ExportXmlQD130'
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'HIS.QD_130_BYT.AUTO_EXPORT_XML_AFTER_48H'
);
COMMIT;
