INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.AssignService.PrintSplitByPatientType', '',
'In phiếu chỉ định từ màn Chỉ định dịch vụ tách tờ theo đối tượng thanh toán trong cùng 1 y lệnh (mỗi đối tượng 1 tờ, mỗi tờ 1 văn bản ký số). In lại từ các màn khác không đổi.' || CHR(13) || CHR(10) ||
'- 1: bật' || CHR(13) || CHR(10) ||
'- 0 hoặc không khai báo: tắt (mặc định), mỗi y lệnh in 1 tờ', '01452', 'HIS.Desktop.Plugins.AssignService'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignService.PrintSplitByPatientType');
COMMIT;