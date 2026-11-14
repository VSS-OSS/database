INSERT INTO HIS_CONFIG
    (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
    'MOS.HIS_KSK_SYNC.HSSK_HCC_2062_CONNECTION_INFO',
    '',
    'Cấu hình hệ thống khai báo thông tin liên thông Khám sức khỏe (QĐ 2062) lên Trục dữ liệu Bộ Y tế.' || CHR(10) ||
    'Giá trị khai báo có dạng MaCsyt|Username|Password|ReceiverId|DataType|Version|TokenUrl|PushUrl|PrivateKey' || CHR(10) ||
    'Ví dụ: 0000000000000|Username|Password|HCC|json/base64|1.0.6|https://ermhub.healthcarecenter.asia/api/auth/login|https://ermhub.healthcarecenter.asia/api/platform/data-sync/push|',
    '01351',
    ''
FROM DUAL
WHERE NOT EXISTS
(
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'MOS.HIS_KSK_SYNC.HSSK_HCC_2062_CONNECTION_INFO'
);
COMMIT;
