INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_TREATMENT.GUARANTEE_CONNECTION_INFO', '',
'Cấu hình kết nối hệ thống bảo lãnh viện phí'|| CHR(13) || CHR(10) ||
'Giá trị khai báo có dạng <Địa chỉ>|<Mã ứng dụng>:<Tài khoản>:<mật khẩu>|<hạn mức đăng  ký mặc định>', '01236',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TREATMENT.GUARANTEE_CONNECTION_INFO
');
COMMIT;