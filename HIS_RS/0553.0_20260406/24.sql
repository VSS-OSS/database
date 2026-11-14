INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.QD_130_BYT.GIAY_CHUYEN_TUYEN_XML1_FORMAT', '',
'Cấu hình lấy thông tin Giấy chuyển tuyến cho XML1:'|| CHR(13) || CHR(10) ||
'- Trường hợp giá trị = 1: ưu tiên lấy OUT_CODE ; nếu không có thì lấy TRANSFER_IN_CODE, nếu không có thì để trống' || CHR(13) || CHR(10) ||
'- Trường hợp khác 1: lấy TRANSFER_IN_CODE; nếu không có thì để trống', '01278',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.QD_130_BYT.GIAY_CHUYEN_TUYEN_XML1_FORMAT');
COMMIT;