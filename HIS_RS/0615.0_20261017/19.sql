INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_KSK_SYNC.KDLSK_2062_CONNECTION_INFO', '',
'Thông tin kết nối liên thông Khám sức khỏe (QĐ 2062) lên Kho dữ liệu sức khỏe toàn dân (hososuckhoe.com.vn) — màn Đồng bộ KSK. Không khai báo = ẩn cổng, không đẩy.' || CHR(13) || CHR(10) ||
'Định dạng: <tài khoản>|<mật khẩu>|<mã đơn vị gửi 13 số>|<khóa bí mật PEM 1 dòng>[|<URL lấy token>|<URL gửi hồ sơ>|<kiểu dữ liệu>|<phiên bản>|<mã đơn vị nhận>]' || CHR(13) || CHR(10) ||
'- Tài khoản/mật khẩu: do Sở Y tế cấp. Mã đơn vị gửi + khóa bí mật: do Bộ Y tế cấp (cùng giá trị cấu hình liên thông KSK BYT, khai lại ở đây). Khóa bí mật có thể để trống (gửi signature rỗng), giữ dấu | nếu khai các trường sau.' || CHR(13) || CHR(10) ||
'- Bỏ trống trường tùy chọn: URL token https://api.hososuckhoe.com.vn/api/v1/resource/authentication/login, URL gửi https://api.hososuckhoe.com.vn/api/v1/medical-record/ksk-lien-thong/kham-suc-khoe, kiểu dữ liệu xml/base64 (hoặc json/base64), phiên bản 1.0, mã đơn vị nhận VTS.' || CHR(13) || CHR(10) ||
'Ví dụ: taikhoan|matkhau|0000000000000|-----BEGIN PRIVATE KEY-----MIIE...-----END PRIVATE KEY-----', '01474', 'HIS.Desktop.Plugins.KskSyncList'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_KSK_SYNC.KDLSK_2062_CONNECTION_INFO');