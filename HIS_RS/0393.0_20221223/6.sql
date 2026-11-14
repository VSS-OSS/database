INSERT INTO HIS_CONFIG (KEY, DESCRIPTION, DEFAULT_VALUE,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.PubSub.TimeCheckConnection',
'Cấu hình khai báo thời gian định kỳ kiểm tra kết nối đến hệ thống giám sát máy trạm. Thời gian tính bằng giây.', '60', '01023',  'HIS.Desktop.Plugins.ChanelManager'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.PubSub.TimeCheckConnection');