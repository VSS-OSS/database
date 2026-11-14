INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.DESKTOP.EXAM.REQUIRED_FIELDS_QD130', '',
'Bắt buộc nhập đầy đủ các thông tin khám bệnh ngoại trú theo QĐ130, gồm: Tiền sử bệnh, Khám toàn thân, Khám bộ phận '|| CHR(13) || CHR(10) ||
'- 1: Có' || CHR(13) || CHR(10) ||
'- Khac 1: không', '01429', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.DESKTOP.EXAM.REQUIRED_FIELDS_QD130');