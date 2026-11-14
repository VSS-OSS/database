update his_config
set description = 'Khai báo thông tin liên thông Khám sức khỏe lên Nền tảng Khám sức khỏe của Sở Y tế TP.HCM.' || CHR(13) || CHR(10) ||
'Khai báo theo dạng: <Mã CSKCB> | <tài khoản> |<mật khẩu> | <địa chỉ lấy token> | <địa chỉ danh mục> | <X-Client-ID> | <Private key> - các thành phần ngăn bởi dấu |'
where config_code = '01374';