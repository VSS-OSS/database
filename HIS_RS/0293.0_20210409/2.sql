INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES ('MOS.EXPORT_XML.NOT_AUTO_EXPORT_XML_NO_EXAM',null,'Cấu hình không tự động xuất xml đối với hồ sơ không có công khám.'|| CHR(13) || CHR(10) || 
'1: Không xuất xml.'|| CHR(13) || CHR(10) || 
'Khác 1: xuất xml.', '');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES ('MOS.LIS.LABCONN.REQUEST_ROOM_CODE_PREFIX',null,'Cấu hình giá trị tiền tố điền bổ sung vào mã phòng yêu cầu Xét nghiệm khi trả dữ liệu thông tin chỉ định cho hệ thống Labconn '|| CHR(13) || CHR(10) || 
'Vd: Nếu cấu hình giá trị là "V", và mã phòng là "PK01" thì khi giá trị mã phòng sẽ gửi trả lại Labconn là "VPK01"', '');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION,MODULE_LINKS) VALUES ('MOS.LIS.LABCONN.REQUEST_DEPRTMENT_CODE_PREFIX',null,'Cấu hình giá trị tiền tố điền bổ sung vào mã khoa yêu cầu Xét nghiệm khi trả dữ liệu thông tin chỉ định cho hệ thống Labconn '|| CHR(13) || CHR(10) || 
'Vd: Nếu cấu hình giá trị là "V", và mã khoa là "KH01" thì khi giá trị mã khoa sẽ gửi trả lại Labconn là "VKH01"', '');

COMMIT;