INSERT INTO HIS_CONFIG
    (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT
    'HIS.Desktop.Plugins.Assign.ServiceDefaultPatyEditOption',
    '1',
    'Phân quyền sửa đối tượng thanh toán của chỉ định đối với dịch vụ đã được thiết lập đối tượng thanh toán mặc định (bảng HIS_SERVICE_DEFAULT_PATY).' || CHR(13) || CHR(10) ||
    '- 1: Chỉ tài khoản có quyền quản trị được sửa' || CHR(13) || CHR(10) ||
    '- 2: Tài khoản có quyền quản trị hoặc người chỉ định được sửa' || CHR(13) || CHR(10) ||
    '- Khác: Không phân quyền, ai cũng được sửa' || CHR(13) || CHR(10) ||
    'Mặc định 1. Cấu hình chỉ có tác dụng với dịch vụ đã khai trong bảng thiết lập; bảng rỗng thì không dịch vụ nào bị siết dù cấu hình đang là 1. Khai được theo chi nhánh qua cột BRANCH_ID.',
    '01350',
    ',HIS.Desktop.Plugins.AssignService,HIS.Desktop.Plugins.AssignServiceTest,HIS.Desktop.Plugins.AssignServiceTestMulti,HIS.Desktop.Plugins.AssignServiceEdit,'
FROM DUAL
WHERE NOT EXISTS
(
    SELECT 1
    FROM HIS_CONFIG
    WHERE KEY = 'HIS.Desktop.Plugins.Assign.ServiceDefaultPatyEditOption'
);
COMMIT;
