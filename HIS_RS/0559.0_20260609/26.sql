INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.RefundByTransfer.PVCBInfo', '', 
'Thông tin kết nối hoàn viện phí qua ngân hàng PVCB bank'|| CHR(13) || CHR(10) ||
'Cấu hình có dạng <Clientid>|<clientSecret>|<auth url>' || CHR(13) || CHR(10) ||
'- <Clientid>: Thông tin clientId do ngân hàng cấp' || CHR(13) || CHR(10) ||
'- <clientSecret>: Thông tin clientSecret do ngân hàng cấp' || CHR(13) || CHR(10) ||
'- <auth url>: Thông tin api đầy đủ phục vụ lấy toke',
'01308',
''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.RefundByTransfer.PVCBInfo');

INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.HIS_TRANS_REQ.REFUND_BY_TRANSFER.LIMIT', '5000000', 
'Cấu hình số tiền giới hạn hoàn tiền chuyển khoản.',
'01309',
''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TRANS_REQ.REFUND_BY_TRANSFER.LIMIT');

COMMIT;