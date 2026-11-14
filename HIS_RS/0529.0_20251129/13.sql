INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.WHO_NCD.CONNECTION_INFO', '',
'Mô tả: Cấu hình thông tin kết nối đến hệ thống WHO NCD Quản lý bênh không lây nhiễm. '|| CHR(13) || CHR(10) ||
'Giá trị có cấu trúc <Địa chỉ>|<program>|<username>|<password base64>' || CHR(13) || CHR(10) ||
'Ví dụ: https://kln.tkyt.vn/ncd_dev/|NCD|vietsen001|VmlldHNlbkAyMDI0',
'01213',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.WHO_NCD.CONNECTION_INFO');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.WHO_NCD.VALIDATE_DATA', '{"DTD":"E08|E08.1|E08.2|E08.3|E08.4|E08.5|E08.6|E08.7|E08.8|E08.9|E09|E09.1|E09.2|E09.3|E09.4|E09.5|E09.6|E09.7|E09.8|E09.9|E10|E10.1|E10.2|E10.3|E10.4|E10.5|E10.6|E10.7|E10.8|E10.9|E11|E11.1|E11.2|E11.3|E11.4|E11.5|E11.6|E11.7|E11.8|E11.9|E12|E12.1|E12.2|E12.3|E12.4|E12.5|E12.6|E12.7|E12.8|E12.9|E13|E13.1|E13.1|E13.1|E13.4|E13.5|E13.6|E13.7|E13.8|E13.9|E14|E14.1|E14.2|E14.3|E14.4|E14.5|E14.6|E14.7|E14.8|E14.9|O24","THA":"I10|I10.1|I10.2|I10.3|I10.4|I10.5|I10.6|I10.7|I10.8|I10.9|I11|I11.2|I11.3|I11.4|I11.5|I11.6|I11.7|I11.8|I11.9|I15|I15.1|I15.2|I15.3|I15.4|I15.5|I15.6|I15.7|I15.8|I15.9|P29.2","DVDTD":"23.0075.1494","DVHBA1C":"23.0083.1523"}',
'Mô tả: Cấu hình chuỗi JSON các thông tin mã bệnh, mã dịch vụ BHYT phục vụ gửi cổng WHO NCD Quản lý bênh không lây nhiễm'|| CHR(13) || CHR(10) ||
'Cấu trúc JSON có dạng ' || CHR(13) || CHR(10) ||
' - DTD: Danh sách mã bệnh đái tháo đường' || CHR(13) || CHR(10) ||
' - THA: Danh sách mã bệnh tăng huyết áp' || CHR(13) || CHR(10) ||
' - DVDTD: Danh sách mã dịch vụ BHYT của dịch vụ đái tháo đường' || CHR(13) || CHR(10) ||
' - DVHBA1C: Danh sách mã dịch vụ BHYT của dịch vụ XN HBA1C',
'01214',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.WHO_NCD.VALIDATE_DATA');
COMMIT;
