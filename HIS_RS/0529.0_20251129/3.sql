INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'MOS.HIS_SERVICE_REQ.GPBL_STORE_CODE_OPTION', '1',
'Mô tả: Cấu hình định dạng sinh số lưu trữ giải phẫu bệnh lý'|| CHR(13) || CHR(10) ||
'1: Mã lưu trữ có dạng: TTTTT/PP/YY. Trong đó:' || CHR(13) || CHR(10) ||
' - TTTTT: thứ tự lưu trữ của mẫu bệnh đó. Nếu y lệnh bị hủy bắt đầu thì số lưu trữ sẽ bị mất và không được cấp lại cho mẫu bệnh khác (dải số lưu trữ sẽ không liên tục);' || CHR(13) || CHR(10) ||
' - PP: Mã phòng xử lý' || CHR(13) || CHR(10) ||
' - YY: 2 số cuối năm lưu trữ.', '01211',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'MOS.HIS_SERVICE_REQ.GPBL_STORE_CODE_OPTION');
COMMIT;
