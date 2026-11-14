INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION,CONFIG_CODE, MODULE_LINKS) 
SELECT 'HIS.Desktop.Plugins.MaxTimeFilter.Option', '', 
'Thiết lập giới hạn số ngày tối đa được phép khi tìm kiếm thông tin trong các chức năng danh sách y lệnh, buồng bệnh. Lưu ý: Giới hạn này không áp dụng cho các tìm kiếm chính xác theo hồ sơ hoặc theo y lệnh.'
, '01166',  'HIS.Desktop.Plugins.ServiceReqList, HIS.Desktop.Plugins.BedRoomPartial'
FROM DUAL 
WHERE NOT EXISTS (SELECT 1 FROM HIS_CONFIG WHERE KEY = 'HIS.Desktop.Plugins.MaxTimeFilter.Option');
COMMIT;