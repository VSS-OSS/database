-- 1. Bật/tắt toàn bộ liên thông CSDL 4750
INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.CSDL_4750.IS_AUTO_SYNC', '0',
'Bật/tắt toàn bộ chức năng liên thông dữ liệu lên CSDL 4750.'|| CHR(13) || CHR(10) ||
'1: bật' || CHR(13) || CHR(10) ||
'Khác 1: tắt', '01339',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.CSDL_4750.IS_AUTO_SYNC');
COMMIT;

-- 2. Thông tin kết nối CSDL 4750 (khai báo theo từng chi nhánh)
INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.CSDL_4750.CONNECTION_INFO', '',
'Cấu hình khai báo thông tin kết nối liên thông CSDL 4750, khai báo riêng theo từng chi nhánh.'|| CHR(13) || CHR(10) ||
'Giá trị khai báo có dạng <địa chỉ gốc>|<tài khoản>|<mật khẩu>' || CHR(13) || CHR(10) ||
'Ví dụ: https://api-csdl4750.moh.gov.vn|username|password', '01340',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.CSDL_4750.CONNECTION_INFO');
COMMIT;

-- 3. Thư mục FSS lưu file XML kết thúc điều trị
INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.CSDL_4750.XML_FOLDER_PATH', '',
'Cấu hình đường dẫn thư mục trên FSS dùng để lưu file XML kết thúc điều trị đẩy lên CSDL 4750.'|| CHR(13) || CHR(10) ||
'Để trống: không lưu file XML', '01341',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.CSDL_4750.XML_FOLDER_PATH');
COMMIT;

-- 4. Đối tượng bệnh nhân áp dụng liên thông
INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.CSDL_4750.PATIENT_TYPE_CODES', '',
'Cấu hình danh sách mã đối tượng bệnh nhân được áp dụng liên thông CSDL 4750, các mã ngăn cách nhau bởi dấu phẩy.'|| CHR(13) || CHR(10) ||
'Để trống: áp dụng cho tất cả đối tượng bệnh nhân (bao gồm cả bệnh nhân không có BHYT)' || CHR(13) || CHR(10) ||
'Ví dụ: 01,02', '01342',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.CSDL_4750.PATIENT_TYPE_CODES');
COMMIT;

-- 5. Số ngày quét đẩy lại của tiến trình nền
INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.CSDL_4750.RETRY_DAY_NUMBER', '30',
'Cấu hình số ngày (tính theo thời gian vào viện của hồ sơ) mà tiến trình nền quét lại các hồ sơ chưa đẩy/đẩy lỗi để đẩy lại lên CSDL 4750.'|| CHR(13) || CHR(10) ||
'Không khai báo hoặc khai báo không hợp lệ: lấy mặc định 30 ngày', '01343',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.CSDL_4750.RETRY_DAY_NUMBER');
COMMIT;
