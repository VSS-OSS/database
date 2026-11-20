INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'HIS.Desktop.Plugins.RegisterV2.HeinPatientTypeDecideRightRoute',
       '0',
       '0',
       'Khung BHYT (màn hình Tiếp đón và các màn hình dùng chung khung BHYT): ô "Mã" (đối tượng khám chữa bệnh) quyết định ô "Loại" (tuyến).' || CHR(13) || CHR(10) ||
       '- 1 (bật): Chọn "Mã" thì "Loại" tự điền theo tuyến khai trong danh mục Đối tượng KCB của mã đó (Trường hợp nếu có, không thì Tuyến), không hỏi và không cho giữ "Loại" lệch với "Mã". Mã không khai Tuyến/Trường hợp thì giữ nguyên "Loại". Đổi "Loại" (chọn tay hoặc tự chọn khi kiểm tra thẻ) mà "Mã" đang chọn khai tuyến khác thì bỏ trống "Mã" để chọn lại. Quét/kiểm tra thẻ vẫn tự chọn "Mã" theo nơi ĐKBĐ như hiện tại.' || CHR(13) || CHR(10) ||
       '- 0 (tắt, mặc định): Như hiện tại - chọn "Mã" lệch "Loại" thì hỏi có cập nhật lại không.',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       'HIS.Desktop.Plugins.RegisterV2',
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.RegisterV2.HeinPatientTypeDecideRightRoute');
COMMIT;