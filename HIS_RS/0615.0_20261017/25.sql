INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_DEPARTMENT_TRAN.ALLOW_EDIT_TRANSFER_TIME', '0',
'Cho phép sửa thời gian chuyển khoa tại màn Chuyển khoa.' || CHR(13) || CHR(10) ||
'1: Cho phép sửa thời gian chuyển khoa tại màn Chuyển khoa; cảnh báo khi thời gian chuyển nhỏ hơn thời gian kết thúc giường tại khoa hiện tại, người dùng xác nhận thì vẫn lưu.' || CHR(13) || CHR(10) ||
'Khác 1: Không cho sửa, thời gian chuyển = thời gian hiện tại.', '01476', 'HIS.Desktop.Plugins.TransDepartment'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_DEPARTMENT_TRAN.ALLOW_EDIT_TRANSFER_TIME');
COMMIT;