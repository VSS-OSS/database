INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.AssignPrescriptionPK.IsCheckPreviousPrescriptionDetail', '',
'Mô tả: Cảnh báo thuốc còn thời gian sử dụng khi kê đơn'|| CHR(13) || CHR(10) ||
'1: Cảnh báo' || CHR(13) || CHR(10) ||
'Khác 1: Không cảnh báo', '01242',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescriptionPK.IsCheckPreviousPrescriptionDetail');
COMMIT;