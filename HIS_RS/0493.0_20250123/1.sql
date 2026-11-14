INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.AssignPrescriptionPK.SaveButtonOption', '1', 
'Cấu hình hệ thống có disabel nút lưu/lưu in(không cho phép sửa đơn) sau khi lưu thông tin đơn thuốc thành công hay không.'|| CHR(13) || CHR(10) ||
'- Giá trị 1: Luôn endable.' || CHR(13) || CHR(10) ||
'- Khác 1: luôn disable.', '01149',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescriptionPK.SaveButtonOption');
COMMIT;