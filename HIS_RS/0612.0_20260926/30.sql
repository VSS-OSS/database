INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.TreatmentList.ALLOW_KSK_CONTRACT_PRESCRIPTION', '',
'Cho phép kê đơn thuốc cho hồ sơ khám sức khỏe theo hợp đồng:' || CHR(13) || CHR(10) ||
'1 = hiện nút Kê đơn thuốc (khám sức khỏe) trên chức năng Hồ sơ điều trị;' || CHR(13) || CHR(10) ||
'Khác 1 = không hiện nút', '01426', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.TreatmentList.ALLOW_KSK_CONTRACT_PRESCRIPTION');

COMMIT;