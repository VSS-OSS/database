INSERT INTO HIS_CONFIG
    (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
    'MOS.HIS_SERVICE_REQ.DO_NOT_EXECUTE_SERVICES_OUTSIDE_SPECIALITY',
    '',
    'Chặn thực hiện y lệnh có dịch vụ nằm ngoài phạm vi chuyên môn của người xử lý.' || CHR(13) || CHR(10) ||
    '- 1: Khi bắt đầu y lệnh (api/HisServiceReq/Start), nếu người đăng nhập ĐÃ khai phạm vi chuyên môn' || CHR(13) || CHR(10) ||
    '     (HIS_EMPLOYEE.SPECIALITY_CODES khác rỗng) thì kiểm tra từng dịch vụ của y lệnh phải được thiết lập' || CHR(13) || CHR(10) ||
    '     cho ít nhất một phạm vi chuyên môn của người đó (HIS_SERVICE_SPECIALITY).' || CHR(13) || CHR(10) ||
    '     Nếu có dịch vụ nằm ngoài phạm vi -> không cho xử lý và báo lỗi tên dịch vụ vi phạm.' || CHR(13) || CHR(10) ||
    '     Người đăng nhập KHÔNG khai phạm vi chuyên môn (SPECIALITY_CODES rỗng) -> không kiểm tra.' || CHR(13) || CHR(10) ||
    '- Khác 1 hoặc không khai key: Không áp dụng (giữ nguyên hành vi hiện tại).' || CHR(13) || CHR(10) ||
    'Mặc định để trống. Khai được theo chi nhánh qua cột BRANCH_ID.',
    '01364',
    'HIS.Desktop.Plugins.HisServiceSpeciality'
FROM DUAL
WHERE NOT EXISTS
(
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'MOS.HIS_SERVICE_REQ.DO_NOT_EXECUTE_SERVICES_OUTSIDE_SPECIALITY'
);

COMMIT;
