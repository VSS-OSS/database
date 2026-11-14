INSERT INTO HIS_CONFIG (KEY, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.HIS_SERE_SERV.VACCINE_EXP_PRICE_OPTION',
'Cấu hình tùy chọn tính giá bán đối với các thuốc được tick "Là Vaccine"'|| CHR(13) || CHR(10) ||
'- 1: Áp dụng theo chính sách giá dịch vụ (thiết lập theo ngày và loại thuốc)' || CHR(13) || CHR(10) ||
'- Khác 1: Lấy theo giá nhập hoặc chính sách giá thuốc (thiết lập theo từng lô thuốc)', '01033', 'HIS.Desktop.Plugins.AssignPrescriptionPK'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERE_SERV.VACCINE_EXP_PRICE_OPTION');
COMMIT;