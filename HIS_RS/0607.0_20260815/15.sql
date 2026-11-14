INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.Library.PrintServiceReqTreatment.IsIncludeExamPatientPrice', '',
'cấu hình bật/tắt việc cộng tiền công khám đồng chi trả vào phiếu hướng dẫn CLS.' || CHR(13) || CHR(10) ||
'1 - Bật' || CHR(13) || CHR(10) ||
'Khác 1-Tắt', '01376',
''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.Library.PrintServiceReqTreatment.IsIncludeExamPatientPrice');