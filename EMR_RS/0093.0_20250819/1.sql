UPDATE EMR_CONFIG SET DESCRIPTION =  'Cấu hình kết nối hệ thống HSM:'|| CHR(13) || CHR(10) ||
'- 1:Sử dụng HSM của BKAV' || CHR(13) || CHR(10) ||
'- 2: Sử dụng HSM của VIETRAD' || CHR(13) || CHR(10) ||
'- 3: Sử dụng HSM của VIETSENS' || CHR(13) || CHR(10) ||
'- 4: Sử dụng HSM EasySign v5.0 của SoftDream' || CHR(13) || CHR(10) ||
'- 5: Sử dụng HSM eSignCloud của Mobile ID' || CHR(13) || CHR(10) ||
'- 6: Sử dụng HSM của VIN-HSM' || CHR(13) || CHR(10) ||
'- 7: Ký sử dụng HSM theo giải pháp VNPT SmartCA. Nếu chọn giá trị này, cần khai báo các thông tin sau trong danh mục “Người ký”: tài khoản ký vào trường “Mã người ký”, mật khẩu vào trường “Mật khẩu”, mã bí mật sinh OTP vào trường “Mã xác thực cấp 2”' || CHR(13) || CHR(10) ||
'- 8: Sử dụng HSM của VGCA-Ban Cơ yếu Chính phủ. Nếu chọn giá trị này, cần khai báo các thông tin sau trong danh mục “Người ký”: tài khoản ký vào trường “Mã người ký”, mật khẩu vào trường “Mật khẩu”' || CHR(13) || CHR(10) ||
'- 9: Sử dụng HSM của CMC CA' || CHR(13) || CHR(10) ||
'- 10: Sử dụng HSM của Viettel. Nếu chọn giá trị này cần khai báo thông tin sau trong danh mục “Người ký”: tài khoản ký vào trường “Mã người ký”' || CHR(13) || CHR(10) ||
'- 11: Sử dụng HSM của IntrustCA. Nếu chọn giá trị này cần khai báo thông tin sau trong danh mục “Người ký”: tài khoản ký vào trường “Mã người ký”, mật khẩu vào trường “Mật khẩu”, mã pin vào trường “Mã xác thực cấp 2”'  || CHR(13) || CHR(10) ||
'- 12: Sử dụng File chứng thư mềm(cer,p12,...). Nếu chọn giá trị này cần khai báo tối thiểu 1 trong các thông tin sau trong danh mục “Người ký”: CMND, Email, SĐT' 
WHERE KEY = 'EMR.HSM.INTEGRATE_OPTION';
COMMIT;