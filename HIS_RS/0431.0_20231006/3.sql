INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.QD_130_BYT.CONNECTION_INFO', '', 
'Cấu hình địa chỉ kết nối api gửi hồ sơ đáp ứng quyết định 130 BYT'|| CHR(13) || CHR(10) ||
'Khai báo theo dạng <địa chỉ>|<tài khoản>|<mật khẩu>' || CHR(13) || CHR(10) ||
'Ví dụ: https://daotaoegw.baohiemxahoi.gov.vn/|000000_BV|123456a@A', '01070', 
'HIS.Desktop.Plugins.ExportXmlQD130'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.QD_130_BYT.CONNECTION_INFO');