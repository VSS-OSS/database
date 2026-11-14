INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.RegisterV2.PrimaryPatientTypeByService', '',
'Cấu hình cho phép đăng ký tiếp đón chọn phụ thu cho từng dịch vụ' || CHR(13) || CHR(10) ||
'Giá trị 1: chọn phụ thu cho từng dịch vụ' || CHR(13) || CHR(10) ||
'Khác 1: chọn phụ thu chung cho toàn bộ dịch vụ', '01181', ''
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1 FROM HIS_CONFIG
    WHERE KEY = 'HIS.Desktop.Plugins.RegisterV2.PrimaryPatientTypeByService'
);
COMMIT;