INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.QD_130_BYT.XML4.MA_BS_DOC_KQ_OPTION', '',
'Cấu hình tài khoản có chứng chỉ hành nghề lấy lên XML4 MA_BS_DOC_KQ'|| CHR(13) || CHR(10) ||
'1: Tài khoản thực hiện y lệnh (EXECUTE_LOGINNAME)' || CHR(13) || CHR(10) ||
'Khác 1: Tài khoản trả kết quả (SUBCLINICAL_RESULT_LOGINNAME), Tài khoản thực hiện y lệnh (EXECUTE_LOGINNAME)', '01210',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'Cấu hình tài khoản có chứng chỉ hành nghề lấy lên XML4 MA_BS_DOC_KQ');
COMMIT;


