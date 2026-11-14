INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.ExportXML.TT12.BidInfo.FromDate', '0',
'Xác định cách lấy thông tin từ ngày, đến ngày khi xuất XML theo TT12:'|| CHR(13) || CHR(10) ||
'Khác 1 - Lấy thông tin chung của thầu (BID.VALID_FROM_TIME / VALID_TO_TIME).'|| CHR(13) || CHR(10) ||
'1 - Lấy theo chi tiết từng thuốc/vật tư (BIMT.FROM_TIME / TO_TIME).', '01285', ',HIS.Desktop.Plugins.BidDetail,'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.ExportXML.TT12.BidInfo.FromDate');