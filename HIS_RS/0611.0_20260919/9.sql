UPDATE HIS_CONFIG
   SET DESCRIPTION =
       'Cấu hình tài khoản có chứng chỉ hành nghề lấy lên XML4 MA_BS_DOC_KQ'
        || CHR(13) || CHR(10) || '1: Tài khoản thực hiện y lệnh (EXECUTE_LOGINNAME)'
        || CHR(13) || CHR(10) || '2: Như 1 nhưng trừ dịch vụ xét nghiệm; dòng xét nghiệm lấy theo "Khác 1, 2"'
        || CHR(13) || CHR(10) || 'Khác 1, 2: Tài khoản trả kết quả (SUBCLINICAL_RESULT_LOGINNAME), Tài khoản thực hiện y lệnh (EXECUTE_LOGINNAME)'
 WHERE KEY = 'HIS.QD_130_BYT.XML4.MA_BS_DOC_KQ_OPTION';

COMMIT;