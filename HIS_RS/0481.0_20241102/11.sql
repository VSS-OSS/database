INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.ExecuteRoom.SendToExtWhenStartOption', '', 
'Cấu hình khai báo mã các phòng gửi thông tin y lệnh sang hệ thống tích hợp sau khi bắt đầu. Danh sách phòng phân cách nhau bởi dấu gạch đứng.',
'01135',
''
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ExecuteRoom.SendToExtWhenStartOption');
Commit;