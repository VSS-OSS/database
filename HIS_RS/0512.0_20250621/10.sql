INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.HIS_TRANSACTION.ALLOW_EDIT_INFO_TRANSACTION_OTHER_DAYS', '', 
'Tùy chọn có được sửa thông tin giao dịch khác ngày hiện tại hay không'|| CHR(13) || CHR(10) ||
'1: Không và chỉ được phép sửa thông tin giao dịch khi được cấp quyền ở màn “Cấp quyền hủy/hoàn hủy giao dịch”' || CHR(13) || CHR(10) ||
'khác 1: Có', '01174',  'HIS.Desktop.Plugins.AssignService'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.HIS_TRANSACTION.ALLOW_EDIT_INFO_TRANSACTION_OTHER_DAYS');

COMMIT;