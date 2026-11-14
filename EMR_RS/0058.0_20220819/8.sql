UPDATE EMR_CONFIG SET 
DESCRIPTION = 'Cấu hình kết nối hệ thống HSM '|| CHR(13) || CHR(10) || 
'1:Sử dụng HSM của BKAV' || CHR(13) || CHR(10) || 
'2: Sử dụng HSM của VIETRAD' || CHR(13) || CHR(10) || 
'3: Sử dụng HSM của VIETSENS' || CHR(13) || CHR(10) || 
'4: Sử dụng HSM EasySign v5.0 của SoftDream'
WHERE KEY = 'EMR.HSM.INTEGRATE_OPTION';

COMMIT;
