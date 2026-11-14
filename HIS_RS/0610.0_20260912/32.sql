INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS)
SELECT 'HIS.Desktop.Plugins.AssignPrescription.ShowAppointmentTime', '',
'Hiển thị ô Ngày hẹn khám trên màn hình Kê đơn'|| CHR(13) || CHR(10) ||
'1 = hiển thị ô Ngày hẹn khám và checkbox tắt cảnh báo' || CHR(13) || CHR(10) ||
'giá trị khác 1 hoặc không khai báo = ẩn, giữ nguyên hành vi hiện tại', '01407',  ''
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.AssignPrescription.ShowAppointmentTime');
COMMIT;