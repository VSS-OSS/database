INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.ConnectionTest.IsRequiredMachine', '', 
'Cấu hình chặn hoặc cảnh báo tại Kết nối xét nghiệm và Trả kết quả vi sinh nếu thiếu thông tin máy trả kết quả xét nghiệm.'
|| CHR(13) || CHR(10) || ' - 1: Chặn'
|| CHR(13) || CHR(10) || ' - 2: Cảnh báo'
|| CHR(13) || CHR(10) || ' - Khác 1 và 2: Kết nối xét nghiệm xử lý theo thiết lập tại giao diện, Trả kết quả vi sinh không Chặn, Cảnh báo',
'01139',
',HIS.Desktop.Plugins.ConnectionTest,HIS.Desktop.Plugins.ReturnMicrobiologicalResults,'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ConnectionTest.IsRequiredMachine');
COMMIT;