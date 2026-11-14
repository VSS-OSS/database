INSERT INTO HIS_RS.HIS_CONFIG
(
    KEY,
    DEFAULT_VALUE,
    DESCRIPTION,
    CONFIG_CODE,
    MODULE_LINKS
)
SELECT
    'MOS.HIS_TRANSACTION_ENABLE_MULTI_DISCOUNT',
    '',
    'Cấu hình cho phép nhập nhiều chiết khấu trong màn thanh toán' || CHR(13) || CHR(10) ||
    '1 - Bật' || CHR(13) || CHR(10) ||
    'Khác 1 - Tắt',
    '01300',
    ''
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1
    FROM HIS_RS.HIS_CONFIG
    WHERE KEY = 'MOS.HIS_TRANSACTION_ENABLE_MULTI_DISCOUNT'
);
COMMIT;
