INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.ExecuteRoom.AllowEarlyExamForAppAppointment', '',
'Bật cảnh báo cho phép khám sớm với bệnh nhân đặt lịch hẹn qua APP.'|| CHR(13) || CHR(10) ||
'1 - Bật' || CHR(13) || CHR(10) ||
'Khác 1 - Tắt', '01334',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.ExecuteRoom.AllowEarlyExamForAppAppointment');