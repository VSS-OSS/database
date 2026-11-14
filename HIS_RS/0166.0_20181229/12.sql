--script của ngọcnt

----- loai phong- menu (mien giam)
INSERT INTO "HIS_RS"."HIS_ROOM_TYPE_MODULE" (ROOM_TYPE_ID, MODULE_LINK) VALUES ('6', 'HIS.Desktop.Plugins.Exemptions');

-----------
--bổ sung key cấu hình hệ thống:
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.EXECUTE_ROOM.MAX_TIME_AUTO_RELOAD','','Tự động tại lại danh sách phòng khám/cls
Giá trị tính theo miligiay');

--CÂU INSERT NÀY BỊ LỖI ĐÃ TỒN TẠI TRÊN DB RELEASE
INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('MOS.BHYT.EXCEED_DAY_ALLOW','0','Số ngày tối đa cho phép bệnh nhân được hưởng BHYT sau khi hết hạn thẻ (theo nghị định 146/2018)');


INSERT INTO HIS_CONFIG (KEY,DEFAULT_VALUE,DESCRIPTION) VALUES ('HIS.Desktop.Plugins.TrackingPrint.IsOrderByType','0','Hiển thị thứ tự thuốc trong tờ điều trị theo nhóm thuốc và đường dùng
0: Không sắp xếp
1: Sắp xếp');