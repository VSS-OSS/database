INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_SEVERE_ILLNESS_INFO.MUST_INPUT_SEVERE_ILLNESS_HOME_CODES', '',
'Cấu hình bắt buộc nhập Thông tin người bệnh nặng xin về theo Loại ra viện.' || CHR(13) || CHR(10) ||
' - Danh sách mã Loại ra viện, phân tách bằng dấu phẩy: Khi kết thúc điều trị với Loại ra viện nằm trong danh sách sẽ hiển thị popup "Thông tin người bệnh nặng xin về".' || CHR(13) || CHR(10) ||
' - NULL hoặc rỗng: Tắt tính năng, giữ nguyên hành vi cũ. Lưu ý: Bật khi viện cần kiểm soát thông tin bệnh nhân nặng xin về theo từng loại ra viện; tắt khi không sử dụng.', '01289', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SEVERE_ILLNESS_INFO.MUST_INPUT_SEVERE_ILLNESS_HOME_CODES');
COMMIT;
