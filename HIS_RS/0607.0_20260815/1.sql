INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_KSK_SYNC.SYT_HCM_CONNECTION_INFO', '',
'Khai báo thông tin liên thông Khám sức khỏe lên Nền tảng Khám sức khỏe của Sở Y tế TP.HCM.' || CHR(13) || CHR(10) ||
'Khai báo theo dạng: <Mã CSKCB> | <tài khoản> |<mật khẩu> | <địa chỉ lấy token> | <địa chỉ danh mục> | <X-Client-ID> | <Private key> - các thành phần ngăn bởi dấu |', '01374',
''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_KSK_SYNC.SYT_HCM_CONNECTION_INFO');