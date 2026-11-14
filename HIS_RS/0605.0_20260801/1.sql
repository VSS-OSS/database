INSERT INTO HIS_CONFIG
    (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
    'MOS.HIS_MATERIAL_TYPE.IMPORT_BY_NAME',
    '',
    'Bật cho phép nhập khẩu loại vật tư theo tên đơn vị tính/hãng sản xuất. Giá trị 1: BẬT, file mẫu và xử lý dữ liệu theo tên ĐVT/hãng sản xuất; khác 1 hoặc để trống: TẮT, xử lý theo mã như hiện tại. Mặc định TẮT.',
    '01345',
    ''
FROM DUAL
WHERE NOT EXISTS
(
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'MOS.HIS_MATERIAL_TYPE.IMPORT_BY_NAME'
);
COMMIT;