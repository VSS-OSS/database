INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.AmountDecimalNumber', '',
'Cấu hình số chữ số sau phần thập phân cho phép khi chỉ định số lượng dịch vụ ở màn chỉ định' || CHR(13) || CHR(10) ||
'Lưu ý: BHYT chỉ cho phép lẻ 3 chữ số sau phần thập phân. Vì vậy, nếu cấu hình vượt quá số này, thì cần hướng dẫn người dùng trong trường hợp chỉ định lẻ quá giới hạn của BHYT thì không đẩy lên cổng BHYT.', '01410', ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.AmountDecimalNumber');
COMMIT;