INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
    'MOS.HIS_MEDICINE_TYPE.SEPARATE_FUNCTIONAL_FOOD_PRINTING',
    '',
    'Cấu hình bật/tắt tách riêng phiếu lĩnh đối với sản phẩm không phải là thuốc khỏi phiếu lĩnh thuốc thường.' || CHR(13) || CHR(10) ||
    '1: Bật — tách riêng phiếu lĩnh sản phẩm không phải là thuốc.' || CHR(13) || CHR(10) ||
    'Khác 1 hoặc để trống: Tắt — in chung theo luồng phiếu lĩnh thuốc thường.',
    '01311',
    ''
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'MOS.HIS_MEDICINE_TYPE.SEPARATE_FUNCTIONAL_FOOD_PRINTING'
);

COMMIT;