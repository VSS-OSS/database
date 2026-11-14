INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
'MOS.HIS_CAREER.IS_SHOW_LEVEL_4',
'',
'Hiển thị thêm cột nhóm nghề nghiệp cấp 4 (theo QĐ 34/2020/QĐ-TTg) trên combo chọn nghề nghiệp ở các chức năng: Tiếp đón, Cập nhật thông tin bệnh nhân, Nhập viện, Kết thúc điều trị/khám, Tạo danh sách bệnh nhân, Người hiến máu, Cấu hình whitelist BHYT...' || CHR(13) || CHR(10) ||
'1 = Hiển thị cột nhóm cấp 4.' || CHR(13) || CHR(10) ||
'Khác 1 hoặc để trống = Ẩn (mặc định). Combo luôn hiển thị cột mã, tên nghề (cấp 5) và nhóm cấp 2, không phụ thuộc cấu hình này.',
'01401', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_CAREER.IS_SHOW_LEVEL_4');
COMMIT;
