INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.TreatmentList.SearchPatientsAcrossHospital', '', 
' - Cấu hình hệ thống ẩn hiện điều kiện lọc theo phạm vi toàn viện tại chức năng hồ sơ điều trị'
|| CHR(13) || CHR(10) || ' - Giá trị 1: Ẩn khi không được thiết lập vai trò - nút.'
|| CHR(13) || CHR(10) || ' - Giá trị khác 1: Hiển thị.',
'01118',
''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.TreatmentList.SearchPatientsAcrossHospital');
COMMIT;


