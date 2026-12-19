-- TN-263 (TTYT Cam Khe): khoa tai khoan co so luu tru do Bo Cong an cap. De trong = chua dung khai bao luu tru.
-- Chay lai nhieu lan duoc.

INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.KBTT.CONNECTION_INFO',
       NULL,
       NULL,
       'Tài khoản cơ sở lưu trú do Bộ Công an cấp để khai báo lưu trú bệnh nhân nội trú.' || CHR(13) || CHR(10) ||
       '- Định dạng: TenDangNhap;MatKhau[;DiaChiApi]' || CHR(13) || CHR(10) ||
       '- Bỏ trống DiaChiApi: dùng địa chỉ chính thức https://api-tbltkbtt.bocongan.gov.vn' || CHR(13) || CHR(10) ||
       '- Có giá trị: màn Tiếp nhận bệnh nhân vào buồng hiện ô "Khai báo lưu trú" (hồ sơ nội trú), tích thì lưu xong gửi khai báo; màn Danh sách khai báo lưu trú gửi được hồ sơ chưa gửi/gửi lỗi.' || CHR(13) || CHR(10) ||
       '- Để trống: ẩn ô "Khai báo lưu trú", màn Danh sách khai báo lưu trú không gửi được.',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.HisBedRoomIn,HIS.Desktop.Plugins.KhaiBaoLuuTruList',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.KBTT.CONNECTION_INFO');

COMMIT;