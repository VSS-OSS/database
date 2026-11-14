INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.AssignService.HisTranReqQRCodeTreatmentPrint', '', 
'Cho phép in ra QR thanh toán theo hồ sơ ở các phiếu chỉ định không' || CHR(13) || CHR(10) || '1- In QR thanh toán theo từng y lệnh' || CHR(13) || CHR(10) || 'Khác 1 - In QR thanh toán theo hồ sơ', '01103',  'HIS.Desktop.Plugins.AssignService'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignService.HisTranReqQRCodeTreatmentPrint');
COMMIT;