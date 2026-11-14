INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.CreateTransReqQR.ShowServiceBhyt', '', 
' - Có hiển thị dịch vụ có đối tượng thanh toán là BHYT hay không.'
|| CHR(13) || CHR(10) || ' - Giá trị 1: có hiển thị.'
|| CHR(13) || CHR(10) || ' - Khác 1: không hiển thị.',
'01121',
''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.CreateTransReqQR.ShowServiceBhyt');
COMMIT;