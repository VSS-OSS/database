
INSERT INTO HIS_CONFIG (KEY, DEFAULT_VALUE, DESCRIPTION, MODULE_LINKS) VALUES ('XML.EXPORT.4210.COLLINEAR.THOI_GIAN_QT', '1', 'Tùy chọn thời gian quyết toán (NAM_QT, THANG_QT) trong XML thông tuyến'|| CHR(13) || CHR(10) ||
'1: Lấy theo thời gian duyệt BHYT, nếu không có thì lấy theo thời gian hiện tại' || CHR(13) || CHR(10) ||
'khác 1: lấy theo thời gian kết thúc điều trị'
, ',HIS.Desktop.Plugins.ExportXmlQD4210,HIS.Desktop.Plugins.Xml4210Collinear,');

COMMIT;