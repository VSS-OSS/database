INSERT INTO HIS_CONFIG (KEY,DESCRIPTION,CONFIG_CODE,MODULE_LINKS ) SELECT 
'HIS.Desktop.PubSubServerInfo','Cấu hình địa chỉ server kết nối kênh quản lý máy trạm','00951', 'HIS.Desktop.Plugins.ChanelManager'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.PubSubServerInfo');