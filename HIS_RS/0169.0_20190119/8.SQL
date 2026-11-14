-- thêm nhóm báo cáo 636
Insert into HIS_REPORT_TYPE_CAT (REPORT_TYPE_CODE,CATEGORY_NAME,CATEGORY_CODE)  select 'MRS00641','Điện tim','ECG' from dual where not exists( select 1 from his_report_type_cat where report_type_code='MRS00641' and category_code='ECG');

INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.Desktop.IsUseRedisCacheServer','0','Có sử dụng chế độ gọi api sử dụng Redis cache server hay không, giá trị = 1: gọi api sử dụng Redis cache server, giá trị khác: gọi api tải dữ liệu theo cách thông thường');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('MOS.PACS.INTEGRATE_OPTION','0','Cấu hình kết nối hệ thống Pacs:
0: Không kết nối đến hệ thống Pacs
1: Kết nối đến hệ thống Pacs của Vietsens
2: Kết nối đến hệ thống Pacs của Sancy');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('MOS.PACS.ADDRESS','','Cấu hình địa chỉ kết nối đến server Pacs:
- RoomCode và Address bắt buộc
- Nếu pacs vietsens thì trường port không bắt buộc
- Nếu pacs sancy thì trường port bắt buộc
[{"RoomCode":"HA1","Address":"http://192.168.1.37","Port":9999},{"RoomCode":"HA2","Address":"http://192.168.1.37","Port":9999}]');
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('MOS.HIS_EXP_MEST.BCS.APPROVE_OTHER_TYPE.IS_ALLOW','0',' Có cho phép thay thế thuốc/vật tư khác yêu cầu khi duyệt phiếu xuất bù cơ số tủ trực:
1: cho phép
0: không cho phép.');