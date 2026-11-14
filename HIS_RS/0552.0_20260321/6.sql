INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.CHECK_IN.HSM.IS_USE_HSM', '',
'Mô tả:' || CHR(13) || CHR(10) ||
'   - Cấu hình địa chỉ kết nối api gửi hồ sơ đáp ứng quyết định 130 BYT' || CHR(13) || CHR(10) ||
'   - Khai báo theo dạng <loại hệ thống>|<tài khoản>|<mật khẩu>|<mã xác thực cấp 2>|<CMND/CCCD>|<serial chứng thư>' || CHR(13) || CHR(10) ||
'   Trong đó : Loại hệ thống khai báo số giá trị giá trị của key cấu hình bệnh án điện từ : EMR.HSM.INTEGRATE_OPTION>', '01275',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.CHECK_IN.HSM.IS_USE_HSM');
COMMIT;