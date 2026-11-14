INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'MOS.HIS_TREATMENT.STORE_BORDEREAU_CODE_OPTION', '1', 
'Cấu hình sinh mã lưu trữ bảng kê' || CHR(13) || CHR(10) || ' 1: Mã có dạng XXXXX. Sinh số theo từng ngày và diện điều trị, Nội trú 1 dãy, không phải nội trú 1 dãy' || CHR(13) || CHR(10) || '2: Mã có dạng <tài khoản>/<năm lưu trữ>/<X> với X là số tăng dần theo năm.',
'01104',  'HIS.Desktop.Plugins.InsuranceExpertise'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TREATMENT.STORE_BORDEREAU_CODE_OPTION');
COMMIT;