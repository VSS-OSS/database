
INSERT INTO HIS_CONFIG(KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('MOS.IS_AUTO_SEND_TEST_RESULT_TO_BIIN', '0', 
('Có gửi thông tin kết quả xét nghiệm lên hệ thống Biin hay không:' || CHR(13) || CHR(10) ||
'1 - Có'  || CHR(13) || CHR(10) ||
'0 - Không' || CHR(13) || CHR(10) ||
'Mặc định là 0.'), 'HIS.Desktop.Plugins.HisExportMestMedicine');

COMMIT;