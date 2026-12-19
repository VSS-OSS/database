INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_KSK_SYNC.FACARE_CONNECTION_INFO', '',
'Thông tin kết nối liên thông Khám sức khỏe lên CSDL khám sức khỏe Sở Y tế Cần Thơ (FaCare) — màn Đồng bộ QĐ 1551. Không khai báo = ẩn cổng, không đẩy.' || CHR(13) || CHR(10) ||
'Định dạng: <API username>|<API password>|<HMAC secret_key>[|<Base URL>]' || CHR(13) || CHR(10) ||
'- 3 trường đầu lấy trên web quản trị FaCare, đúng môi trường sử dụng.' || CHR(13) || CHR(10) ||
'- Base URL bỏ trống = https://api-csdlksk.soytecantho.vn/admin-api (chính thức). Thử nghiệm: https://api-csdlksk-sb.soytecantho.vn/admin-api' || CHR(13) || CHR(10) ||
'Ví dụ: taikhoan_api|matkhau|khoabimat', '01507', 'HIS.Desktop.Plugins.KskSyncList'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_KSK_SYNC.FACARE_CONNECTION_INFO');
COMMIT;
