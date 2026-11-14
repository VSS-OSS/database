INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.ExecuteRoom.ShowNoteOption', '', 
'Cấu hình hệ thống có hiển thị cảnh báo bằng nội dung ghi chú của y lệnh khi xử lý hay không'|| CHR(13) || CHR(10) ||
'- 1: Không hiển thị cảnh báo' || CHR(13) || CHR(10) ||
'- Khác 1: Luôn hiển thị cảnh báo nếu có', '01145',  ''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ExecuteRoom.ShowNoteOption');
COMMIT;