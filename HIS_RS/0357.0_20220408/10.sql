INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('HIS.Desktop.Plugins.TrackingCreate.BloodPresOption', '0', 
'Tùy chọn hiển thị thông tin kê máu khi tạo tờ điều trị' || CHR(13) || CHR(10) || CHR(13) || CHR(10) ||
'- 1: Cho phép hiển thị thông tin máu trên tờ điều trị ngay sau khi kê (kể cả trong trường hợp chưa được duyệt)' || CHR(13) || CHR(10) ||
'- Khác 1: Chỉ hiển thị thông tin máu đã được duyệt trên tờ điều trị'
, 'HIS.Desktop.Plugins.TrackingCreate,HIS.Desktop.Plugins.HisTrackingList');
COMMIT;