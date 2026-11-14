INSERT INTO HIS_CONFIG
    (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
    'MOS.HIS_SERVICE_REQ.CLS.UNFINISH_UNSTART_PERMISSION_MODE',
    '1',
    'Chế độ phân quyền hủy kết thúc / hủy bắt đầu y lệnh tại phòng CLS.' || CHR(13) || CHR(10) ||
    '- 1: Mọi tài khoản đều được hủy (giữ nguyên hành vi hiện tại).' || CHR(13) || CHR(10) ||
    '- 2: Chỉ tài khoản được tích cờ HIS_EMPLOYEE.ALLOW_UNFINISH_UNSTART_SEREREQ = 1 mới được hủy.' || CHR(13) || CHR(10) ||
    '- Khác hoặc không khai key: Không phân quyền, ai cũng được hủy.' || CHR(13) || CHR(10) ||
    'Mặc định 1 (tương thích ngược). Chỉ áp dụng cho y lệnh CLS. Khai được theo chi nhánh qua cột BRANCH_ID.',
    '01359',
    ''
FROM DUAL
WHERE NOT EXISTS
(
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'MOS.HIS_SERVICE_REQ.CLS.UNFINISH_UNSTART_PERMISSION_MODE'
);
COMMIT;