INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.HIS_TRAN_REQ.CTG_INFO.CUST_NAME_OPTION', '', 
'Cấu hình hệ thống có bỏ thông tin bệnh viện ra khỏi thông tin "Tên hiển thị trên App/Web dưới dạng tên người thụ hưởng" hay không'|| CHR(13) || CHR(10) ||
'- Giá trị 1: Không hiển thị tên bệnh viện' || CHR(13) || CHR(10) ||
'- Khác 1: Vãn hiển thị tên bệnh viện.', '01218',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TRAN_REQ.CTG_INFO.CUST_NAME_OPTION');
COMMIT;
