INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.AssignPrescription.ENABLE_TREATMENT_PRESCRIPTION', '0',
'Bật/tắt kê đơn điều trị từ phòng khám + lọc kho theo loại + bỏ ràng buộc thanh toán cho đơn điều trị'|| CHR(13) || CHR(10) ||
'0 mặc định; BV HAGL đặt 1 để bật', '01324',  'HIS.Desktop.Plugins.AssignPrescriptionPK'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescription.ENABLE_TREATMENT_PRESCRIPTION');
COMMIT;