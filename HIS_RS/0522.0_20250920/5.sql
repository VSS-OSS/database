INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.QD_130_BYT.XML3.KHONG_LAY_DVU_KHONG_THUC_HIEN', '',
'1: Không lấy các dịch vụ được đánh dấu không thực hiện lên xml3'|| CHR(13) || CHR(10) ||
'khác 1: lấy cả các dịch vụ được đánh dấu không thực hiện lên xml3', '01192',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.QD_130_BYT.XML3.KHONG_LAY_DVU_KHONG_THUC_HIEN');
COMMIT;

