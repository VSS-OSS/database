INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.CSDL_CANTHO_3176.CONNECTION_INFO', '',
'Cấu hình khai báo thông tin kết nối liên thông hồ sơ khám chữa bệnh (QĐ 3176) lên Cổng CSDL Y tế TP Cần Thơ.' || CHR(13) || CHR(10) ||
'Giá trị khai báo có dạng <địa chỉ API>|<tài khoản>|<mật khẩu>[|<đường lấy token>|<đường gửi>]' || CHR(13) || CHR(10) ||
'Bỏ trống 2 đường cuối: mặc định api/get-token và api/csdl-3176/import-csdl-3176-by-xml-file-khong-dong-bo' || CHR(13) || CHR(10) ||
'Ví dụ: https://api-csdl-yte.cantho.gov.vn|username|password' || CHR(13) || CHR(10) ||
'Không khai báo: ẩn ô "Đồng bộ KCB lên Cổng CSDL Y tế Cần Thơ (QĐ 3176)" tại màn XML 130, không đẩy dữ liệu.',
'01447', 'HIS.Desktop.Plugins.ExportXmlQD130'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.CSDL_CANTHO_3176.CONNECTION_INFO');