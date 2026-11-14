INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.QD_130_BYT.NGUOI_THUC_HIEN_XN_OPTION', '',
'Có lấy thông tin người lấy mẫu , người nhận mẫu cho NGUOI_THUC_HIEN hay không' || CHR(13) || CHR(10) ||
'1  người nhận mẫu (Receive_Sample_Loginname) không lấy thông tin Người lấy mẫu(SAMPLER_LOGINNAME)' || CHR(13) || CHR(10) ||
'2 Người lấy mẫu(SAMPLER_LOGINNAME) và người nhận mẫu (Receive_Sample_Loginname)' || CHR(13) || CHR(10) ||
'khác 1 : 2 xử lý như hiện tại   Người lấy mẫu(SAMPLER_LOGINNAME)', '01408', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.QD_130_BYT.NGUOI_THUC_HIEN_XN_OPTION');
COMMIT;