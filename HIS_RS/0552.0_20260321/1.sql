INSERT INTO HIS_CONFIG (KEY,DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.PatientUpdate.AllowEditBloodGroupRh',
'Cho phép sửa nhóm máu, RH trong sửa thông tin bệnh nhân:'|| CHR(13) || CHR(10) ||
'1: Không và chỉ cho phép sửa khi đã phân quyền vai trò - nút HIS000051' || CHR(13) || CHR(10) ||
'Khác 1: cho phép sửa mà không cần phân quyền',
'01273', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.PatientUpdate.AllowEditBloodGroupRh');
COMMIT;