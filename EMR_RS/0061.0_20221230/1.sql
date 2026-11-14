UPDATE EMR_CONFIG SET 
DESCRIPTION = 'Cấu hình kết nối hệ thống HSM '|| CHR(13) || CHR(10) || 
'- 1:Sử dụng HSM của BKAV' || CHR(13) || CHR(10) || 
'- 2: Sử dụng HSM của VIETRAD' || CHR(13) || CHR(10) || 
'- 3: Sử dụng HSM của VIETSENS' || CHR(13) || CHR(10) || 
'- 4: Sử dụng HSM EasySign v5.0 của SoftDream' || CHR(13) || CHR(10) || 
'- 5: Sử dụng HSM eSignCloud của Mobile ID' || CHR(13) || CHR(10) || 
'- 6: Sử dụng HSM của VIN-HSM'
WHERE KEY = 'EMR.HSM.INTEGRATE_OPTION';