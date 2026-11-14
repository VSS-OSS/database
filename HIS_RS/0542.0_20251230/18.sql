INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_ANTIBIOTIC_REQUEST.AllowApproveWhenEmergency', '',
'cho phép duyệt phiếu yêu cầu sử dụng kháng sinh nếu được tích là cấp cứu nếu phiếu xuất gắn với phiếu yêu cầu sử dụng kháng sinh đã hoàn thành'|| CHR(13) || CHR(10) ||
'1: Cho phép' || CHR(13) || CHR(10) ||
'Khác 1: Không cho phép ' , '01234',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_ANTIBIOTIC_REQUEST.AllowApproveWhenEmergency');
COMMIT;