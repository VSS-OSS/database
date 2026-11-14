INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.QD_130_BYT.GIAY_CHUYEN_TUYEN_FORMAT', '<#OUT_CODE;>', 
'Cấu hình khai báo giá trị cho GIAY_CHUYEN_TUYEN trong XML13 theo các key.'|| CHR(13) || CHR(10) ||
'- <#OUT_CODE;> : Số chuyển viện' || CHR(13) || CHR(10) ||
'- <#OUT_CODE_NUM_XX;> : Số chuyển viện với định dạng số ký tự hiển thị. Số lượng ký tự X khác nhau sẽ cho định dạng số chữ số khác nhau.' || CHR(13) || CHR(10) ||
'- <#OUT_MONTH;> : tháng ra viện dạng mm.' || CHR(13) || CHR(10) ||
'- <#OUT_YEAR;> : năm ra viện dạng yyyy.' || CHR(13) || CHR(10) ||
'- <#OUT_YEAR_SHORT;> : năm ra viện dạng yy'
, '01153',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.QD_130_BYT.GIAY_CHUYEN_TUYEN_FORMAT');

COMMIT;