INSERT INTO SDA_CONFIG_APP (KEY, DESCRIPTION, APP_CODE, MODULE_LINKS) 
SELECT 'CONFIG_KEY__HIS_DESKTOP__OPTION_FORM_NOTIFY', 
'- Nếu không có giá trị hoặc giá trị = 0 khi có notify hiển thị giao diện cửa sổ thông báo dạng danh sách(giao diện thông báo cũ đang dùng)'|| CHR(13) || CHR(10) ||
'- Nếu giá trị = 1 khi có notify hiển thị giao diện cửa sổ thông báo mới: gồm tên bệnh viện, nội dung thông báo, thời gian thông báo. Có nhiều thông báo sẽ hiển thị cùng lúc nhiều cửa sổ thông báo, mỗi cửa sổ hiển thị nội dung của 1 dòng thông báo',
'HIS',
'HIS.Desktop.Notify, HIS.Desktop.Plugins.SdaNotify'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM SDA_CONFIG_APP WHERE KEY = 'CONFIG_KEY__HIS_DESKTOP__OPTION_FORM_NOTIFY');