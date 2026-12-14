INSERT INTO HIS_CONFIG (KEY, VALUE, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS, IS_ACTIVE)
SELECT 'MOS.HIS_TRACKING.ONLY_DOCTOR_CAN_CREATE',
       '0',
       '0',
       'Chặn tài khoản không phải bác sĩ tạo mới tờ điều trị (khắc phục sai CCHN trên XML5 gửi BHXH).' || CHR(13) || CHR(10) ||
       '- 1: Chỉ tài khoản được tích "Là bác sĩ" trong Tài khoản nhân viên mới được tạo mới tờ điều trị (kể cả sao chép, Lưu ký, tab tờ điều trị ở Xử lý khám). Tài khoản khác bị báo "Tài khoản của bạn không phải bác sĩ, không được phép tạo tờ điều trị. Vui lòng liên hệ bác sĩ điều trị.". Không chặn xem, in, sửa tờ điều trị có sẵn. Đồng thời XML5 (XML 130) chỉ lấy CCHN người sửa cuối tờ điều trị khi người đó là bác sĩ, không thì lấy CCHN người tạo.' || CHR(13) || CHR(10) ||
       '- 0 hoặc để trống: Như hiện tại - mọi tài khoản tạo được tờ điều trị; XML5 lấy CCHN người sửa cuối, không có thì lấy người tạo.',
       LPAD(TO_CHAR(NVL((SELECT MAX(TO_NUMBER(TRIM(CONFIG_CODE))) FROM HIS_CONFIG WHERE REGEXP_LIKE(TRIM(CONFIG_CODE), '^[0-9]+$')), 0) + 1), 5, '0'),
       NULL,
       1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_TRACKING.ONLY_DOCTOR_CAN_CREATE');
COMMIT;
