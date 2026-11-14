INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.PaymentQrCode.MBBInfo', '', 
'Cấu hình QR của ngân hàng MBbank'
|| CHR(13) || CHR(10) || ' {"MerchantCode":"Mã merchant","TerminalId":"Mã điểm thu","PartnerCode":"Mã đối tác","Channel":"tên kênh","ChannelUser":"user của kênh","ChannelUserBranch":"chi nhánh của user","ExpDate":"thời hạn qr (số phút)"}'
,
'01133',
''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.PaymentQrCode.MBBInfo');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.PaymentQrCode.VCBInfo', '', 
'Cấu hình QR của ngân hàng VCbank'
|| CHR(13) || CHR(10) || ' {"MerchantCode":"Mã merchant","TerminalId":"Mã điểm thu","PartnerCode":"Mã đối tác","Channel":"tên kênh","ChannelUser":"user của kênh","ChannelUserBranch":"chi nhánh của user","ExpDate":"thời hạn qr (số phút)"}'
,
'01134',
''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.PaymentQrCode.VCBInfo');
COMMIT;